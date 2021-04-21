From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.kaitaistruct: add compression functionality
Date: Wed, 21 Apr 2021 00:49:42 +0000
Message-ID: <119992.rc617127555@nixpkgs.nixlore.dev>
In-Reply-To: <119992.patch.d043a23408f2@nixpkgs.nixlore.dev>
References: <119992@nixpkgs.nixlore.dev> <119992.patch.d043a23408f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119992#discussion_r617127555
X-GitHub-Login: SuperSandro2000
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

Maybe you want to add the maintainers team here, too.
