From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sun, 06 Mar 2022 19:36:38 +0000
Message-ID: <162745.rc820277320@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc820265258@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc820265258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r820277320
X-GitHub-Login: ulrikstrid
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

I don't understand this comment, do you want me to change how the package is fetched?
