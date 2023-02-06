From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Mon, 06 Feb 2023 21:49:57 +0000
Message-ID: <210902.rc1097957165@nixpkgs.nixlore.dev>
In-Reply-To: <210902.patch.b2fdba820a86@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev> <210902.patch.b2fdba820a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#discussion_r1097957165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1543,6 +1543,7 @@ mapAliases ({
>    truecrypt = throw "'truecrypt' has been renamed to/replaced by 'veracrypt'"; # Converted to throw 2022-02-22
>    tuijam = throw "tuijam has been removed because Google Play Music was discontinued"; # Added 2021-03-07
>    turbo-geth = throw "turbo-geth has been renamed to erigon"; # Added 2021-08-08
> +  tvbrowser-bin = throw "tvbrowser-bin was removed because it is now built from sources; use 'tvbrowser' instead"; # Added 2023-02-04

...if this would be a normal alias and not a throw immediately
