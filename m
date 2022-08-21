From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.betterproto: init at 2.0.0b5
Date: Sun, 21 Aug 2022 02:04:25 +0000
Message-ID: <187533.rc950774266@nixpkgs.nixlore.dev>
In-Reply-To: <187533@nixpkgs.nixlore.dev>
References: <187533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187533#discussion_r950774266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto/test.nix b/pkgs/development/python-modules/betterproto/test.nix
> @@ -0,0 +1,34 @@
> [...]
> +    pytest-mock
> +    tomlkit
> +    grpcio-tools
> +    betterproto
> +  ] ++ betterproto.optional-dependencies.compiler;
> +
> +  preCheck = ''
> +    python3 -m tests.generate

```suggestion
    {python.interpreter} -m tests.generate
```
