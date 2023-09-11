From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Drop last decade's aliases
Date: Mon, 11 Sep 2023 21:09:00 +0000
Message-ID: <254418.rc1322076574@nixpkgs.nixlore.dev>
In-Reply-To: <254418.patch.0c6349764111@nixpkgs.nixlore.dev>
References: <254418@nixpkgs.nixlore.dev> <254418.patch.0c6349764111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254418#discussion_r1322076574
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1994,8 +1994,7 @@ mapAliases ({
>      https://www.zabbix.com/documentation/current/manual/installation/upgrade_notes_500
>    ''; # Added 2020-08-17
>  
> -  # Added 2019-09-06
> -  zeroc_ice = pkgs.zeroc-ice;
> +  zeroc_ice = throw "'zeroc_ice' has been renamed to/replaced by 'pkgs.zeroc-ice'"; # Converted to throw 2023-09-10

The pkgs. prefix can be dropped here
