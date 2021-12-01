From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pylama: 7.7.1 -> 8.0.6
Date: Wed, 01 Dec 2021 03:40:59 +0000
Message-ID: <147524.rc759830896@nixpkgs.nixlore.dev>
In-Reply-To: <147524.patch.93935c113d9a@nixpkgs.nixlore.dev>
References: <147524@nixpkgs.nixlore.dev> <147524.patch.93935c113d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147524#discussion_r759830896
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydocstyle/default.nix b/pkgs/development/python-modules/pydocstyle/default.nix
> @@ -1,33 +1,40 @@
> [...]
> +  format = "setuptools";
> +
>    src = fetchFromGitHub {
>      owner = "PyCQA";
>      repo = pname;
>      rev = version;
> -    sha256 = "03z8miyppm2xncrc9yjilwl7z5c5cpv51zha580v64p8sb2l0j7j";
> +    hash = "sha256-j0WMD2qKDdMaKG2FxrrM/O7zX4waJ1afaRPRv70djkE=";

I would prefer it to be sha256, I think a lot of the update scripts look for it
