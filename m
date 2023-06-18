From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-testinfra: init at 8.1.0
Date: Sun, 18 Jun 2023 18:10:40 +0000
Message-ID: <223291.rc1233353794@nixpkgs.nixlore.dev>
In-Reply-To: <223291.patch.7bff033522e9@nixpkgs.nixlore.dev>
References: <223291@nixpkgs.nixlore.dev> <223291.patch.7bff033522e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223291#discussion_r1233353794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-testinfra/default.nix b/pkgs/development/python-modules/pytest-testinfra/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # https://github.com/pytest-dev/pytest-testinfra/blob/8.1.0/test/conftest.py#L228
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +    sed -i '54imarkers = \
> +    \ttestinfra_hosts(host_selector): mark test to run on selected hosts \
> +    \tdestructive: mark test as destructive \
> +    \tskip_wsl: skip test on WSL, no systemd support' setup.cfg
> +    '';

```suggestion
  '';
```
