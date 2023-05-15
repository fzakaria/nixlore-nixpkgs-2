From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Mon, 15 May 2023 13:46:49 +0000
Message-ID: <230370.rc1193866745@nixpkgs.nixlore.dev>
In-Reply-To: <230370.rc1192617755@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.rc1192617755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1193866745
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-python-client/default.nix b/pkgs/development/python-modules/openapi-python-client/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    autoflake
> +    httpx
> +    python-dateutil
> +    jinja2
> +    black
> +    pydantic
> +    attrs
> +    isort

How to ignore the tests? I can't even run them since `pydantic` is required...

![image](https://github.com/NixOS/nixpkgs/assets/252042/3d96842e-3b8c-4f2c-87b0-938fd6eda874)
