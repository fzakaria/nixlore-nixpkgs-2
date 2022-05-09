From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.validict: init at 0.5.1
Date: Mon, 09 May 2022 14:02:39 +0000
Message-ID: <171558.rc868050974@nixpkgs.nixlore.dev>
In-Reply-To: <171558.patch.4aca8f66af5e@nixpkgs.nixlore.dev>
References: <171558@nixpkgs.nixlore.dev> <171558.patch.4aca8f66af5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171558#discussion_r868050974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/validobj/default.nix b/pkgs/development/python-modules/validobj/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "validobj";
> +  version = "0.5.1";
> +  format = "pyproject";
> +
> +  # tests are missing from the PyPi tarball

```suggestion
```
Then please fetch from github https://github.com/Zaharid/validobj/tree/master/validobj/tests
