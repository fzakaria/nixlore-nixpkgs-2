From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiogram: init at 2.25.1
Date: Sat, 22 Jul 2023 20:53:45 +0000
Message-ID: <244909.rc1271341918@nixpkgs.nixlore.dev>
In-Reply-To: <244909.patch.6baf91f97429@nixpkgs.nixlore.dev>
References: <244909@nixpkgs.nixlore.dev> <244909.patch.6baf91f97429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244909#discussion_r1271341918
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, pytest-asyncio
> +, pytest-lazy-fixture
> +, redis
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aiogram";
> +  version = "2.25.1";

```suggestion
  version = "2.25.1";
  format = "setuptools";
```
