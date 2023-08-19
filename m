From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkosi: init at 15.2-pre
Date: Sat, 19 Aug 2023 08:36:41 +0000
Message-ID: <249564.rc1299156810@nixpkgs.nixlore.dev>
In-Reply-To: <249564.patch.f008df386354@nixpkgs.nixlore.dev>
References: <249564@nixpkgs.nixlore.dev> <249564.patch.f008df386354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249564#discussion_r1299156810
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -0,0 +1,62 @@
> +{ lib
> +, pkgs
> +, fetchFromGitHub
> +, python3

similar to the above. if you use the callPackage under python 3, you can use the python libs directly as inputs.
