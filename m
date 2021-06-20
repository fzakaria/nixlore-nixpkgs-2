From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idasen: init at 0.7.1
Date: Sun, 20 Jun 2021 16:23:12 +0000
Message-ID: <127495.rc654958166@nixpkgs.nixlore.dev>
In-Reply-To: <127495.patch.0c201d1f78e7@nixpkgs.nixlore.dev>
References: <127495@nixpkgs.nixlore.dev> <127495.patch.0c201d1f78e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127495#discussion_r654958166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/idasen/default.nix b/pkgs/development/python-modules/idasen/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, bleak
> +, pyyaml
> +, voluptuous
> +, pytest
> +, pytest-asyncio
> +, poetry-core
> +}:
> +buildPythonPackage rec {

```suggestion
}:

buildPythonPackage rec {
```
