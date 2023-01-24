From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Tue, 24 Jan 2023 10:00:30 +0000
Message-ID: <161344.rc1085052255@nixpkgs.nixlore.dev>
In-Reply-To: <161344.rc1084693451@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev> <161344.rc1084693451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#discussion_r1085052255
X-GitHub-Login: Et7f3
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

Ok I will do another round. I see other packages with the same issue.
