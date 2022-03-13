From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sun, 13 Mar 2022 12:07:16 +0000
Message-ID: <162745.rc825438237@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc820265258@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc820265258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r825438237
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

I have now changed how we get `owee` sources, are we good to go on this now?
