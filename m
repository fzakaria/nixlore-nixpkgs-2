From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.relation-algebra: init
Date: Tue, 11 May 2021 13:53:25 +0000
Message-ID: <122362.rc630189071@nixpkgs.nixlore.dev>
In-Reply-To: <122362.patch.a2d34953fb3d@nixpkgs.nixlore.dev>
References: <122362@nixpkgs.nixlore.dev> <122362.patch.a2d34953fb3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122362#discussion_r630189071
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/relation-algebra/default.nix b/pkgs/development/coq-modules/relation-algebra/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  owner = "damien-pous";
> +
> +  releaseRev = v: "v${v}";
> +
> +  release."1.7.5".sha256 = "sha256-XdO8agoJmNXPv8Ho+KTlLCB4oRlQsb0w06aM9M16ZBU=";
> +  release."1.7.4".sha256 = "sha256-o+v2CIAa2+9tJ/V8DneDTf4k31KMHycgMBLaQ+A4ufM=";
> +  release."1.7.3".sha256 = "sha256-4feSNfi7h4Yhwn5L+9KP9K1S7HCPvsvaVWwoQSTFvos=";
> +  release."1.7.2".sha256 = "sha256-B5TJayqiCBc86Qis0nNOv5KBcAGorqxjcCPRy8YmyMo=";

> hash mismatch in fixed-output derivation '/nix/store/i9p2qhbb7chs8v36wvzmd5ak9gg00fvb-source':
  wanted: sha256:1jn84v3cpl93f1isrbm805q834mz9rrx5b08x4y1f25259mwk507
  got:    sha256:0sh3z731rp1nyh11lkj0mm8xpayx1vk23q8bvhrw2d19gf6hv2kz
