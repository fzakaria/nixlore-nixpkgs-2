From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64-netplay-server: drop
Date: Sat, 12 Dec 2026 20:55:47 +0000
Message-ID: <600597.rc4900586339@nixpkgs.nixlore.dev>
In-Reply-To: <600597.rc4890239865@nixpkgs.nixlore.dev>
References: <600597@nixpkgs.nixlore.dev> <600597.rc4890239865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600597#discussion_r4900586339
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2591,7 +2592,7 @@ mapAliases {
>    silver-searcher = throw "'silver-searcher' has been removed as it has seen no development since 2020 and is stuck on the obsolete pcre library. Consider using 'silver-searcher-ng', which is a fork with support for PCRE2.";
>    silverbullet-cli = lib.warnOnInstantiate "'silverbullet-cli' has been merged with 'silverbullet'. This package is now redundant." silverbullet; # Added 2026-10-28
>    simple64 = throw "'simple64' has been removed as it is archived and unmaintained upstream. Consider using 'gopher64' or 'rmg' instead."; # Added 2026-10-31
> -  simple64-netplay-server = gopher64-netplay-server; # Added 2026-08-01
> +  simple64-netplay-server = throw "'simple64-netplay-server' has been renamed to/replaced by 'gopher64-netplay-server'"; # Converted to throw 2026-12-10

That works and is clearer, thanks. Done!
