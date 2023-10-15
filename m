From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.desktop-entry-lib: init at 3.1
Date: Sun, 15 Oct 2023 07:51:06 +0000
Message-ID: <260650.rc1359805596@nixpkgs.nixlore.dev>
In-Reply-To: <260650.patch.2e22b70d8dfe@nixpkgs.nixlore.dev>
References: <260650@nixpkgs.nixlore.dev> <260650.patch.2e22b70d8dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260650#discussion_r1359805596
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/desktop-entry-lib/default.nix b/pkgs/development/python-modules/desktop-entry-lib/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pytestCheckHook
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "desktop_entry_lib" ];
> +  passthru.updateScript = gitUpdater { };

No needed Python module usually works fine with `nix-update`.

```suggestion
```
