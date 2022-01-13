From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.enaml: 0.13.0 -> 0.14.0
Date: Thu, 13 Jan 2022 20:15:38 +0000
Message-ID: <154930.c1012482309@nixpkgs.nixlore.dev>
In-Reply-To: <154930@nixpkgs.nixlore.dev>
References: <154930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154930#issuecomment-1012482309
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixpkgs-review` failures seem unrelated: /nix/store/y59alpddkxlwzksli9ay2685sp3y9ag6-python3.9-debugpy-1.5.1.drv fails to build due to test failures. I can build `inkcut` on `nixos-unstable` with this patch though, and it fixes the problem described in #154266
