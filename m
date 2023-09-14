From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 14 Sep 2023 17:41:07 +0000
Message-ID: <224881.rc1326318981@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1325328885@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1325328885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1326318981
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
> @@ -0,0 +1,257 @@
> [...]
> +, sqlite
> +, libidn2
> +, systemd
> +, stateDir ? "/etc/pihole"
> +, ...
> +}:
> +
> +(resholve.mkDerivation (finalAttrs: {

Gotcha, reverted to the recursive set for now. Will see about raising in resholve
