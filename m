From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Tue, 04 Jul 2023 13:33:56 +0000
Message-ID: <241386.rc1252039169@nixpkgs.nixlore.dev>
In-Reply-To: <241386.r1512901113@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev> <241386.r1512901113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#discussion_r1252039169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xontrib-fish-completer/default.nix b/pkgs/development/python-modules/xontrib-fish-completer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  patches = [
> +    ./remove-xonsh-dependency.patch
> +  ];
> +
> +  checkInputs = [
> +    pytest

```suggestion
    pytestCheckHook
```
