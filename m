From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: init at 6.103.3
Date: Thu, 30 Sep 2021 11:26:06 +0000
Message-ID: <139755.rc719311138@nixpkgs.nixlore.dev>
In-Reply-To: <139755.patch.3ac689e0b46f@nixpkgs.nixlore.dev>
References: <139755@nixpkgs.nixlore.dev> <139755.patch.3ac689e0b46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139755#discussion_r719311138
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6903,6 +6903,10 @@ with pkgs;
>  
>    leatherman = callPackage ../development/libraries/leatherman { };
>  
> +  ledit = callPackage ../development/ocaml-modules/ledit {

You can also move the package in a more relevant directory (e.g., `tools/misc/` or `tools/system/`).
