From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.1
Date: Mon, 03 Apr 2023 07:34:56 +0000
Message-ID: <223745.rc1155583700@nixpkgs.nixlore.dev>
In-Reply-To: <223745.patch.f3110378434d@nixpkgs.nixlore.dev>
References: <223745@nixpkgs.nixlore.dev> <223745.patch.f3110378434d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223745#discussion_r1155583700
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camlimages/default.nix b/pkgs/development/ocaml-modules/camlimages/default.nix
> @@ -17,8 +15,10 @@ buildDunePackage rec {
>      sha256 = "1m2c76ghisg73dikz2ifdkrbkgiwa0hcmp21f2fm2rkbf02rq3f4";
>    };
>  
> +  duneVersion = "3";
> +
>    nativeBuildInputs = [ cppo ];
> -  buildInputs = [ dune-configurator graphics lablgtk stdio ];
> +  buildInputs = [ dune-configurator graphics lablgtk stdio findlib ];

This change isn't related to this PR because it fixes master bug.
