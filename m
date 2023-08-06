From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] health: 0.94.0 -> 0.95.0
Date: Sun, 06 Aug 2023 18:25:25 +0000
Message-ID: <247545.rc1285248917@nixpkgs.nixlore.dev>
In-Reply-To: <247545.patch.32e050583d29@nixpkgs.nixlore.dev>
References: <247545@nixpkgs.nixlore.dev> <247545.patch.32e050583d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247545#discussion_r1285248917
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/health/default.nix b/pkgs/applications/misc/health/default.nix
> @@ -18,36 +18,22 @@
> [...]
> -    patches = [ ./update_gtk4_cargo_deps.patch ];
>      name = "${pname}-${version}";
> -    hash = "sha256-j0I0vKoGaf2pce2C/xkz+nJYCfLvHB5F6Q9XpJtABMI=";
> +    hash = "sha256-8fa3fa+sFi5H+49B5sr2vYPkp9C9s6CcE0zv4xB8gww=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Usually it requires to remove fetchpatch from the arglist.
