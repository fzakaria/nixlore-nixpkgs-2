From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 06:29:49 +0000
Message-ID: <161788.rc849122159@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r849122159
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -15,7 +15,7 @@ mkDerivation rec {
>      sha256 = "sha256-TfdLbDsjjPC/8BoEVm4mXePxQ8KX+9jgwKqUR1lcyOk=";
>    };
>  
> -  patches = lib.optionals nixos-extensions [ ./fullnamegs.patch ./nixos-extensions-paths.patch ];
> +  patches = lib.optionals nixos-extensions [ ./userjob.patch ./fullnamegs.patch ./nixos-extensions-paths.patch ];

Would be nice to add some comment explaining each patch, see https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
