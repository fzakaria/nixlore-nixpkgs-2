From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit: init at 3.2.7, js2py: init at 0.71, pyjsparser: init at 2.7.1
Date: Fri, 06 Aug 2021 07:21:48 +0000
Message-ID: <132796.rc684006346@nixpkgs.nixlore.dev>
In-Reply-To: <132796.patch.1e5a4f5a300b@nixpkgs.nixlore.dev>
References: <132796@nixpkgs.nixlore.dev> <132796.patch.1e5a4f5a300b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132796#discussion_r684006346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/js2py/default.nix b/pkgs/development/python-modules/js2py/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  dontUseSetuptoolsCheck = true;
> +
> +  meta = with lib; {
> +    homepage =
> +      "JavaScript to Python Translator & JavaScript interpreter written in 100% pure Python";
> +    description =
> +      "JavaScript to Python Translator & JavaScript interpreter written in 100% pure Python";

```suggestion
    homepage = "JavaScript to Python Translator & JavaScript interpreter written in 100% pure Python";
    description = "JavaScript to Python Translator & JavaScript interpreter written in 100% pure Python";
```
homepage must be an URL.
