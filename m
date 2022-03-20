From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sun, 20 Mar 2022 06:16:10 +0000
Message-ID: <162745.rc830565221@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc830482287@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc830482287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r830565221
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix b/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ ocaml findlib ];
> -  buildInputs = [ astring pprint ];
> +  propagatedBuildInputs = [ astring pprint ];

Not sure how to do this :thinking:
