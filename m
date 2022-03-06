From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sun, 06 Mar 2022 17:43:10 +0000
Message-ID: <162745.rc820265258@nixpkgs.nixlore.dev>
In-Reply-To: <162745.r901102580@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.r901102580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r820265258
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/owee/default.nix b/pkgs/development/ocaml-modules/owee/default.nix
> @@ -1,15 +1,17 @@
> [...]
>    minimumOCamlVersion = "4.06";
>    pname = "owee";
> -  version = "0.3";
> +  version = "0.4";
> +
> +  nativeBuildInputs = [ pkg-config ];
>  
>    src = fetchFromGitHub {

The source is there: https://github.com/let-def/owee/releases/download/v0.4/owee-0.4.tbz
