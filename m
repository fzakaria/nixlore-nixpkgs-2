From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.aiometer
Date: Sun, 10 Sep 2023 22:06:14 +0000
Message-ID: <250486.rc1320868836@nixpkgs.nixlore.dev>
In-Reply-To: <250486.r1618926841@nixpkgs.nixlore.dev>
References: <250486@nixpkgs.nixlore.dev> <250486.r1618926841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250486#discussion_r1320868836
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiometer/default.nix b/pkgs/development/python-modules/aiometer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = version;
> +    hash = "sha256-Db6AWNWZ5AhMFrbjBRVOFlDpzegsqNL3k5dmTHrjSi8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.setuptools-scm
> +    python3.pkgs.wheel

```suggestion
    setuptools
    setuptools-scm
    wheel
```
