From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xorgserver:_1.20.14_=E2=86=92_21.1.7?=
Date: Tue, 20 Dec 2022 17:37:54 +0000
Message-ID: <206805.c1359888640@nixpkgs.nixlore.dev>
In-Reply-To: <206805@nixpkgs.nixlore.dev>
References: <206805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206805#issuecomment-1359888640
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though, what weirds me out is that I don't understand how the `Section "Files"` header and `EndSection` footer could be missing altogether even if `modules` or `fonts.fonts` are null or misconfigured.
> 
@jyooru how exactly did you obtain the `xserver.conf` files? Can you check the build log of your configuration (e.g. with `nix log`) and / or its output path, if those lines are really not written?
