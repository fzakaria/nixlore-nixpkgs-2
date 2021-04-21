From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.kaitaistruct: add compression functionality
Date: Wed, 21 Apr 2021 12:02:04 +0000
Message-ID: <119992.rc617469989@nixpkgs.nixlore.dev>
In-Reply-To: <119992.rc617127555@nixpkgs.nixlore.dev>
References: <119992@nixpkgs.nixlore.dev> <119992.rc617127555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119992#discussion_r617469989
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaitaistruct/default.nix b/pkgs/development/python-modules/kaitaistruct/default.nix
> @@ -9,6 +23,15 @@ buildPythonPackage rec {
> [...]
> +
> +  propagatedBuildInputs = lib.optionals withCompress [
> +    lz4
> +  ];
> +
>    meta = with lib; {
>      description = "Kaitai Struct: runtime library for Python";
>      homepage = "https://github.com/kaitai-io/kaitai_struct_python_runtime";

Yeah, probably should since it is otherwise not maintained.
