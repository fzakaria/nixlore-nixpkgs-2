From: "GustavoPeredo" <GustavoPeredo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Fri, 15 Oct 2021 13:13:21 +0000
Message-ID: <141583.rc729807423@nixpkgs.nixlore.dev>
In-Reply-To: <141583.rc728495008@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.rc728495008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r729807423
X-GitHub-Login: GustavoPeredo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    substituteInPlace src/preload.conf.in --replace "default_memcached" "${memcached}"
> +    substituteInPlace src/preload.conf.in --replace "default_doscan" "${doscan}"
> +    substituteInPlace src/preload.conf.in --replace "default_dopredict" "${dopredict}"
> +    substituteInPlace src/preload.conf.in --replace "default_autosave" "${autosave}"
> +    substituteInPlace src/preload.conf.in --replace "/usr/;/lib;/var/cache/;!/" "${mapprefix}"
> +    substituteInPlace src/preload.conf.in --replace "!/usr/sbin/;!/usr/local/sbin/;/usr/;!/" "${exeprefix}"
> +    substituteInPlace src/preload.conf.in --replace "default_maxprocs" "${processes}"
> +    substituteInPlace src/preload.conf.in --replace "default_sortstrategy" "${sortstrategy}"

Thanks for the links, they were very useful!
