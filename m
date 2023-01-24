From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Tue, 24 Jan 2023 09:49:40 +0000
Message-ID: <161344.rc1085037089@nixpkgs.nixlore.dev>
In-Reply-To: <161344.rc1084693451@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev> <161344.rc1084693451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#discussion_r1085037089
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_tools/default.nix b/pkgs/development/ocaml-modules/ppx_tools/default.nix
> @@ -5,6 +5,7 @@ let param =
>      version = "6.4";
>      sha256 = "15v7yfv6gyp8lzlgwi9garz10wpg34dk4072jdv19n6v20zfg7n1";
>      useDune2 = true;
> +    nativeBuildInputs = [cppo];
>      buildInputs = [cppo];

Can't remember but might be that there's a library component of `cppo` that was also needed?
