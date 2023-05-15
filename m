From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Mon, 15 May 2023 13:36:32 +0000
Message-ID: <230370.rc1193849990@nixpkgs.nixlore.dev>
In-Reply-To: <230370.rc1192617755@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.rc1192617755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1193849990
X-GitHub-Login: SuperSandro2000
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

If the tests try to run those tools against the downloaded source, we should disable/ignore them. They can only fail in the future and don't provide us with any value.
