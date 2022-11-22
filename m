From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Tue, 22 Nov 2022 13:25:01 +0000
Message-ID: <167234.rc1029323564@nixpkgs.nixlore.dev>
In-Reply-To: <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev> <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#discussion_r1029323564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -21,47 +62,29 @@ in buildPythonApplication rec {
> [...]
> +    # https://github.com/gramps-project/gramps/pull/1347
> +    export HOME="$(mktemp -d)"
>    '';
>  
> -  # https://github.com/NixOS/nixpkgs/issues/149812
> -  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
> -  strictDeps = false;
> +  doCheck = true;

thats the default for buildPythonApplication
