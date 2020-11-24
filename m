From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.aioitertools: init at 0.7.0
Date: Tue, 24 Nov 2020 21:58:23 +0000
Message-ID: <95828.rc529910015@nixpkgs.nixlore.dev>
In-Reply-To: <95828.patch.3f5fe0c8733f@nixpkgs.nixlore.dev>
References: <95828@nixpkgs.nixlore.dev> <95828.patch.3f5fe0c8733f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95828#discussion_r529910015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  checkPhase = ''
> +    ${python.interpreter} -m aioitertools.tests
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/omnilib/aioitertools";
> +    description = "Implementation of itertools, builtins, and more for AsyncIO and mixed-type iterables.";

```suggestion
    description = "Implementation of itertools, builtins, and more for AsyncIO and mixed-type iterables";
```
