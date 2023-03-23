From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Thu, 23 Mar 2023 10:44:23 +0000
Message-ID: <222155.c1480964039@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#issuecomment-1480964039
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside there is an argument to be made that NixOS' `nixpkgs.nix` module should really be called `pkgs.nix` along with the option (`nixpkgs -> pkgs`). Perhaps, also to avoid option name clashes with NixOS, the introduced option could be called `pkgs`, and assume purity, thus avoiding the cost of evaluating the impurity wrapping code on `pkgs`.
