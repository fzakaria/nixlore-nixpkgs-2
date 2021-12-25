From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sat, 25 Dec 2021 16:40:44 +0000
Message-ID: <146795.rc775153619@nixpkgs.nixlore.dev>
In-Reply-To: <146795.rc775149281@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.rc775149281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r775153619
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -0,0 +1,92 @@
> [...]
> +        BindReadOnlyPaths = [
> +          builtins.storeDir
> +          "/etc/ssl"
> +          "/etc/static/ssl"
> +        ];
> +
> +        BindPaths = [
> +          "/etc/resolv.conf"

``/dev/null`` didn't work unfortunately, but ``/etc/tetrd/resolv.conf`` method did work.
I'll update it in a sec.
