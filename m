From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xorgserver:_1.20.14_=E2=86=92_21.1.7?=
Date: Mon, 06 Mar 2023 16:38:01 +0000
Message-ID: <206805.c1456481278@nixpkgs.nixlore.dev>
In-Reply-To: <206805@nixpkgs.nixlore.dev>
References: <206805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206805#issuecomment-1456481278
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke the xorg-xserver build on aarch64-darwin. It requires `libcvxt` to build and builds fine once passed into `buildInputs`.

https://hydra.nixos.org/build/211444524

But I do wonder who even consume xorg-xserver on aarch64-darwin. If the answer is noone, why not disable it in the first place?

![image](https://user-images.githubusercontent.com/131599/223174185-65ca799c-6a64-4640-a208-3d3fb4566b02.png)
