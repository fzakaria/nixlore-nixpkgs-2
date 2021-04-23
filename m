From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sedlex_2: 2.2 -> 2.3
Date: Fri, 23 Apr 2021 13:12:01 +0000
Message-ID: <119622.rc619208298@nixpkgs.nixlore.dev>
In-Reply-To: <119622.rc618672304@nixpkgs.nixlore.dev>
References: <119622@nixpkgs.nixlore.dev> <119622.rc618672304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119622#discussion_r619208298
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sedlex/2.nix b/pkgs/development/ocaml-modules/sedlex/2.nix
> @@ -4,12 +4,11 @@
> [...]
> -, ppx_tools_versioned
> -, ocaml-migrate-parsetree
> +, ppxlib
>  , uchar
>  }:
>  
> -if lib.versionOlder ocaml.version "4.02.3"
> +if lib.versionOlder ocaml.version "4.04"

Fixed. Thanks!
