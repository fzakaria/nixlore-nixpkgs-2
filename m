From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gallia: 1.0.3 -> 1.1.4
Date: Thu, 22 Dec 2022 21:22:39 +0000
Message-ID: <206209.rc1055860092@nixpkgs.nixlore.dev>
In-Reply-To: <206209.patch.6c9748bb9670@nixpkgs.nixlore.dev>
References: <206209@nixpkgs.nixlore.dev> <206209.patch.6c9748bb9670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206209#discussion_r1055860092
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gallia/default.nix b/pkgs/tools/security/gallia/default.nix
> @@ -29,22 +32,19 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +
>    checkInputs = with python3.pkgs; [
>      pytestCheckHook
> +    pytest-asyncio
>    ];
>  
> -  postPatch = ''
> -    substituteInPlace pyproject.toml \

At least `msgspec` has to be adjusted. We already have  `msgspec 0.11.0`.
