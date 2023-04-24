From: "camoles" <camoles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.emulateApp is bringing very old revisions of android images
Date: Mon, 24 Apr 2023 12:15:03 +0000
Message-ID: <226133.c1520046354@nixpkgs.nixlore.dev>
In-Reply-To: <226133@nixpkgs.nixlore.dev>
References: <226133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226133#issuecomment-1520046354
X-GitHub-Login: camoles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @hadilq! One additional detail, watching the logs when I am using the android emulator, I suspect that the newest, correct version of the image is *also* being fetched, but apparently not being used. To give some more context, the reason I even noticed this bug in the first place was because in api level 26, that old image breaks some of my app automated tests, and the breakage doesn't happen with the image revision downloaded by Android Studio.
