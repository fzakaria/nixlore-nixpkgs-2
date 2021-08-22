From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maestral-gui: 1.4.6 -> 1.4.8
Date: Sun, 22 Aug 2021 21:07:48 +0000
Message-ID: <135258.rc693557198@nixpkgs.nixlore.dev>
In-Reply-To: <135258.patch.48c079758a4b@nixpkgs.nixlore.dev>
References: <135258@nixpkgs.nixlore.dev> <135258.patch.48c079758a4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135258#discussion_r693557198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
> @@ -44,8 +45,26 @@ buildPythonPackage rec {
> [...]
> +    "test_filestatus"
> +    # Requires systemd
> +    "test_autostart"
> +    # Network access
> +    "test_check_for_updates"
> +    # Tries to look at /usr/local/share
> +    "test_path_exists_case_insensitive"
> +    # Tried to look at /usr/local/share

```suggestion
```
