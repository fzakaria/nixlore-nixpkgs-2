From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Fri, 19 Mar 2021 22:28:10 +0000
Message-ID: <116953.rc598005135@nixpkgs.nixlore.dev>
In-Reply-To: <116953@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r598005135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/extlib/1.7.8.nix b/pkgs/development/ocaml-modules/extlib/1.7.8.nix
> @@ -0,0 +1,30 @@
> [...]
> +  # De facto, option minimal=1 seems to be the default.  See the README.
> +  buildPhase     = "make ${if minimal then "minimal=1" else ""} build";
> +  installPhase   = "make ${if minimal then "minimal=1" else ""} install";
> +
> +  meta = {
> +    homepage = "https://github.com/ygrek/ocaml-extlib";
> +    description = "Enhancements to the OCaml Standard Library modules";
> +    license = lib.licenses.lgpl21;

lgpl21Only or lpgl21Plus?
