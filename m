From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Thu, 29 Jun 2023 13:27:49 +0000
Message-ID: <240183.rc1246621305@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.dc172aee9bd9@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.dc172aee9bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1246621305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tskit/default.nix b/pkgs/development/python-modules/tskit/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-phhBTAHAPlBnmzSiLmPYDMg1Mui85NZacni3WuYAc6c=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +    cython
> +    numpy

```suggestion
```
