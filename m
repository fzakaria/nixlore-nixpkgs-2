From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Sat, 30 Apr 2022 13:31:15 +0000
Message-ID: <170756.rc862356099@nixpkgs.nixlore.dev>
In-Reply-To: <170756.rc862354833@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.rc862354833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r862356099
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -8,57 +8,61 @@
> [...]
>  , numpy
>  , pandas
>  , parsy
>  , poetry-core
> +, poetry-dynamic-versioning
>  , pyarrow
> +, pydantic
>  , pytest

pytest automatically gets imported when using `pytestCheckHook`
