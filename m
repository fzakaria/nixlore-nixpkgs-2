From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2020.Q3.1 -> 2020.Q3.2
Date: Thu, 23 Jul 2020 19:54:19 +0000
Message-ID: <93698.c663201416@nixpkgs.nixlore.dev>
In-Reply-To: <93698@nixpkgs.nixlore.dev>
References: <93698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93698#issuecomment-663201416
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sidenote: Do you know the best way to build a 32-bit package by chance? (#93027)

No experience, but I think adding to

https://github.com/NixOS/nixpkgs/blob/bb259afcc622777089357b3db38b2799c6e2acfb/pkgs/top-level/all-packages.nix#L11799

and then modifying the derivation to support i686 (like you did in your branch).
