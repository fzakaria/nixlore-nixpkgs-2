From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.taskcat: Init at 0.9.25
Date: Fri, 12 Nov 2021 15:42:47 +0000
Message-ID: <139330.rc748389221@nixpkgs.nixlore.dev>
In-Reply-To: <139330.patch.115729312762@nixpkgs.nixlore.dev>
References: <139330@nixpkgs.nixlore.dev> <139330.patch.115729312762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139330#discussion_r748389221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataclasses-jsonschema/default.nix b/pkgs/development/python-modules/dataclasses-jsonschema/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace ", 'pytest-ordering'" ""
> +  '';
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +    pytest-runner

```suggestion
```
