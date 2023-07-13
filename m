From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterspades: init at 0.1.5
Date: Thu, 13 Jul 2023 20:33:59 +0000
Message-ID: <228973.rc1263029414@nixpkgs.nixlore.dev>
In-Reply-To: <228973.patch.f5738361a8d0@nixpkgs.nixlore.dev>
References: <228973@nixpkgs.nixlore.dev> <228973.patch.f5738361a8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228973#discussion_r1263029414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/betterspades/wrapper.sh b/pkgs/games/betterspades/wrapper.sh
> @@ -0,0 +1,36 @@
> [...]
> +else
> +  cfgdir=~/.config
> +fi
> +if [ -f "$cfgdir/betterspades/config.ini" ]; then
> +  ln -s -- "$cfgdir/betterspades/config.ini" "$dir/config.ini"
> +else
> +  mkdir -p -- "$cfgdir/betterspades"
> +  cp -- "$pdir/share/data/config.ini" "$cfgdir/betterspades/config.ini"

You can tell cp to create the missing directories
