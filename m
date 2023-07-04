From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odig: Init at 0.0.9
Date: Tue, 04 Jul 2023 14:04:16 +0000
Message-ID: <241493.rc1252072851@nixpkgs.nixlore.dev>
In-Reply-To: <241493.patch.b94953dbd41c@nixpkgs.nixlore.dev>
References: <241493@nixpkgs.nixlore.dev> <241493.patch.b94953dbd41c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241493#discussion_r1252072851
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/odig/default.nix b/pkgs/development/ocaml-modules/odig/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    description = "Lookup documentation of installed OCaml packages";
> +    longDescription = ''
> +      odig is a command line tool to lookup documentation of installed OCaml
> +      packages. It shows package metadata, readmes, change logs, licenses,
> +      cross-referenced `odoc` API documentation and manuals.
> +    '';
> +    homepage = "https://erratique.ch/software/odig";
> +    license = licenses.isc;

What is the right license ? The description says:

> odig is distributed under the ISC license. The theme fonts have their own licenses.

The extra licenses in Opam are: `"LicenseRef-ParaType-Free-Font-License" "LicenseRef-DejaVu-fonts"`
