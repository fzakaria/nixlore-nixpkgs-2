From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyvisa: init at 1.11.3, python3Packages.pyvisa-py: init at 0.5.1
Date: Fri, 21 May 2021 19:31:50 +0000
Message-ID: <123868.rc637177101@nixpkgs.nixlore.dev>
In-Reply-To: <123868.patch.5007b894c505@nixpkgs.nixlore.dev>
References: <123868@nixpkgs.nixlore.dev> <123868.patch.5007b894c505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123868#discussion_r637177101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvisa-py/default.nix b/pkgs/development/python-modules/pyvisa-py/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "pyvisa";
> +    repo = "pyvisa-py";
> +    rev = version;
> +    hash = "sha256-V1BS+BvHVI8h/rynLnOHvQdIR6RwQrNa2p2S6GQug98=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools_scm

```suggestion
    setuptools-scm
```
