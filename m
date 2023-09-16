From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: remove
Date: Sat, 16 Sep 2023 14:23:53 +0000
Message-ID: <255419.rc1327967448@nixpkgs.nixlore.dev>
In-Reply-To: <255419.rc1327963444@nixpkgs.nixlore.dev>
References: <255419@nixpkgs.nixlore.dev> <255419.rc1327963444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255419#discussion_r1327967448
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1186,6 +1186,7 @@ mapAliases ({
>    ncat = throw "'ncat' has been renamed to/replaced by 'nmap'"; # Converted to throw 2022-02-22
>    neap = throw "neap was removed from nixpkgs, as it relies on python2"; # Added 2022-01-12
>    neochat = libsForQt5.kdeGear.neochat; # added 2022-05-10
> +  neofetch = throw "neofetch was removed: upstream had not updated it since 2021-12-10. Seek for alternative fetchers, like afetch."; # Added 2023-09-16

Seriously?
I was thinking in a minimal, C-only or shell-only fetcher, but the one I found is older?

Is there any options at all?
