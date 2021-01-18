From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esy: init at 0.6.6
Date: Mon, 18 Jan 2021 12:56:51 +0000
Message-ID: <96234.rc559548385@nixpkgs.nixlore.dev>
In-Reply-To: <96234.patch.027e5e3aadc1@nixpkgs.nixlore.dev>
References: <96234@nixpkgs.nixlore.dev> <96234.patch.027e5e3aadc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96234#discussion_r559548385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/esy/solve-cudf.nix b/pkgs/development/tools/ocaml/esy/solve-cudf.nix
> @@ -0,0 +1,53 @@
> [...]
> +    set -- $srcs
> +    cp $2 $npm/package.json
> +  '';
> +
> +  meta = {
> +    homepage = https://github.com/andreypopp/esy-solve-cudf;
> +    description = "package.json workflow for native development with Reason/OCaml";
> +    license = stdenv.lib.licenses.gpl3;

same as above.
