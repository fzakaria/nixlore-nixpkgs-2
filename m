From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spidermonkey_1_8_5: drop
Date: Sun, 21 Mar 2021 14:27:40 +0000
Message-ID: <117094.rc598287908@nixpkgs.nixlore.dev>
In-Reply-To: <117094.rc598218746@nixpkgs.nixlore.dev>
References: <117094@nixpkgs.nixlore.dev> <117094.rc598218746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117094#discussion_r598287908
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -109,6 +109,8 @@ mapAliases ({
>    conntrack_tools = conntrack-tools; # added 2018-05
>    cool-old-term = cool-retro-term; # added 2015-01-31
>    coprthr = throw "coprthr has been removed."; # added 2019-12-08
> +  couchdb = throw "couchdb was removed from nixpkgs, use couchdb3 instead"; # added 2021-03-03
> +  couchdb2 = throw "couchdb2 was removed from nixpkgs, use couchdb3 instead"; # added 2021-03-03

I didn't.
