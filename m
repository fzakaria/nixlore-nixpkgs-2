From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium via ozone/wayland can not play videos
Date: Wed, 25 Nov 2020 12:50:43 +0000
Message-ID: <104885.c733687478@nixpkgs.nixlore.dev>
In-Reply-To: <104885@nixpkgs.nixlore.dev>
References: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-733687478
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least when I run `chromium -enable-features=UseOzonePlatform` it starts in XWayland and videos work fine. I don't know much more about the whole thing, sorry.

Also toggling `chrome://flags/#enable-accelerated-video-decode` does not seem to change anything (console log shows the same errors).
