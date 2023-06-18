From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Sun, 18 Jun 2023 23:25:45 +0000
Message-ID: <237770.rc1233404793@nixpkgs.nixlore.dev>
In-Reply-To: <237770.patch.5de79e7e62e2@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.patch.5de79e7e62e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1233404793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/enochecker-test/default.nix b/pkgs/development/tools/enochecker-test/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    enochecker-core
> +    exceptiongroup
> +    idna
> +    iniconfig
> +    jsons
> +    packaging
> +    pluggy
> +    pytest

```suggestion
```
we don't propagate pytest
