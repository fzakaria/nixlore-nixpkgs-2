From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] ocamlPackages.ppxlib: 0.23.0 -> 0.24.0
Date: Fri, 21 Jan 2022 15:10:57 +0000
Message-ID: <154901.rc789739010@nixpkgs.nixlore.dev>
In-Reply-To: <154901.patch.d44ba14495f3@nixpkgs.nixlore.dev>
References: <154901@nixpkgs.nixlore.dev> <154901.patch.d44ba14495f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154901#discussion_r789739010
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = version;
> +    sha256 = "qQHvAPNQBbsvlQRh19sz9BtfhhMOp3uPthVozc1fpw8=";
> +  };
> +
> +  buildInputs = [
> +    fix
> +    menhirLib
> +    menhirSdk

Should these libraries be propagated?

Also, this package won’t build with OCaml < 4.08 (please set `minimalOCamlVersion`).
