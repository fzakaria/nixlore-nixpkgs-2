From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 14 Sep 2023 03:53:59 +0000
Message-ID: <224881.rc1325322815@nixpkgs.nixlore.dev>
In-Reply-To: <224881.patch.473754524ad8@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.patch.473754524ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1325322815
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
> @@ -0,0 +1,257 @@
> [...]
> +, ncurses
> +, util-linux
> +, resholve
> +, sqlite
> +, libidn2
> +, systemd
> +, stateDir ? "/etc/pihole"
> +, ...

```suggestion
```
