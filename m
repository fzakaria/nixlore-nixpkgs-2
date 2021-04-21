From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:14:50 +0000
Message-ID: <120009.rc617115107@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.f72f9ff62489@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.f72f9ff62489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617115107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugincode/default.nix b/pkgs/development/python-modules/plugincode/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  preConfigure = ''
> +    rm configure
> +  '';
> +
> +  propagatedBuildInputs = [
> +    setuptools_scm

```suggestion

  nativeBuildInputs = [
    setuptools-scm
  ];

  propagatedBuildInputs = [
```
