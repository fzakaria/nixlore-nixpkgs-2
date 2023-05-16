From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Tue, 16 May 2023 09:54:54 +0000
Message-ID: <230370.rc1194917944@nixpkgs.nixlore.dev>
In-Reply-To: <230370.patch.5f85e6d1cb8a@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.patch.5f85e6d1cb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1194917944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-python-client-integration-tests/default.nix b/pkgs/development/python-modules/openapi-python-client-integration-tests/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    attrs
> +    httpx
> +    poetry-core
> +    python-dateutil
> +  ];

This seems to be mixed up between build and runtime dependencies. I would guess that poetry-core is right here and the others would want to do to propagatedBuildInputs
