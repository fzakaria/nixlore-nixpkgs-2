From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.1
Date: Tue, 04 Apr 2023 07:07:06 +0000
Message-ID: <223745.rc1156819302@nixpkgs.nixlore.dev>
In-Reply-To: <223745.rc1155583700@nixpkgs.nixlore.dev>
References: <223745@nixpkgs.nixlore.dev> <223745.rc1155583700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223745#discussion_r1156819302
X-GitHub-Login: ulrikstrid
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

Might as well fix it while we're in here
