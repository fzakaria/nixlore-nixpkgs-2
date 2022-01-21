From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] ocamlPackages.ppxlib: 0.23.0 -> 0.24.0
Date: Fri, 21 Jan 2022 17:48:55 +0000
Message-ID: <154901.rc789876227@nixpkgs.nixlore.dev>
In-Reply-To: <154901.rc789739010@nixpkgs.nixlore.dev>
References: <154901@nixpkgs.nixlore.dev> <154901.rc789739010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154901#discussion_r789876227
X-GitHub-Login: romildo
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

Done.
