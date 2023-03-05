From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tvbrowser: clean up derivation file
Date: Sun, 05 Mar 2023 06:59:11 +0000
Message-ID: <219386.rc1125608668@nixpkgs.nixlore.dev>
In-Reply-To: <219386.rc1124968623@nixpkgs.nixlore.dev>
References: <219386@nixpkgs.nixlore.dev> <219386.rc1124968623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219386#discussion_r1125608668
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1571,7 +1571,7 @@ mapAliases ({
>    truecrypt = throw "'truecrypt' has been renamed to/replaced by 'veracrypt'"; # Converted to throw 2022-02-22
>    tuijam = throw "tuijam has been removed because Google Play Music was discontinued"; # Added 2021-03-07
>    turbo-geth = throw "turbo-geth has been renamed to erigon"; # Added 2021-08-08
> -  tvbrowser-bin = throw "tvbrowser-bin was removed because it is now built from sources; use 'tvbrowser' instead"; # Added 2023-02-04

I agree in general, however, it seems nicer for stable branch users to give them a grace period where both package names work.  I guess that's one of the main use cases of `aliases.nix`; at least, that's what is being done in similar cases.
