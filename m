From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.typing-booster: 2.7.5 -> 2.19.10
Date: Thu, 15 Dec 2022 13:50:36 +0000
Message-ID: <206250.rc1049662508@nixpkgs.nixlore.dev>
In-Reply-To: <206250.patch.b5d5d71a456a@nixpkgs.nixlore.dev>
References: <206250@nixpkgs.nixlore.dev> <206250.patch.b5d5d71a456a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206250#discussion_r1049662508
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix
> @@ -13,17 +13,15 @@ in
> [...]
>      owner = "mike-fabian";
>      repo = "ibus-typing-booster";
>      rev = version;
> -    sha256 = "072mi8r10v78sfs81zxdwfabf87fp872c99c5iral1ywwa4iynpl";
> +    sha256 = "Ie3cQ1YC+LB5I5LtKyJ0RO+dyjFbVsemW110t3gPmCM=";
>    };
>  
> -  patches = [ ./hunspell-dirs.patch ];

No longer needed: we can use `DICPATH` now.
