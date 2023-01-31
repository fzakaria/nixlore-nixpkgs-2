From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cinnamon.cinnamon-common: various changes
Date: Tue, 31 Jan 2023 14:25:16 +0000
Message-ID: <213561.rc1092007784@nixpkgs.nixlore.dev>
In-Reply-To: <213561.patch.6997aefc84d0@nixpkgs.nixlore.dev>
References: <213561@nixpkgs.nixlore.dev> <213561.patch.6997aefc84d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213561#discussion_r1092007784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
> @@ -52,6 +53,23 @@
> [...]
>  
> +let
> +  pythonEnv = python3.withPackages (pp: with pp; [
> +    dbus-python
> +    setproctitle
> +    pygobject3
> +    pycairo
> +    python3.pkgs.xapp # The scope prefix is required

You are really sure on this? Not just xapp?
