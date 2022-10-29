From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audacity on `unstable` is the alpha version
Date: Sat, 29 Oct 2022 15:44:02 +0000
Message-ID: <198439.c1295877158@nixpkgs.nixlore.dev>
In-Reply-To: <198439@nixpkgs.nixlore.dev>
References: <198439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198439#issuecomment-1295877158
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I don't think I set the rev wrong in #194937. ~What should it be other than `Audacity-3.2.1`?~

According to https://github.com/archlinux/svntogit-community/commit/e75759ddb40682af3e95f53201dfe059763a29cb the flag `-DAUDACITY_BUILD_LEVEL=2` must be set for the build will be marked as release. I'll make a PR for this, but I still think it is pretty unrelated to the bugs.
