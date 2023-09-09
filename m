From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sat, 09 Sep 2023 13:37:05 +0000
Message-ID: <254149.rc1320566573@nixpkgs.nixlore.dev>
In-Reply-To: <254149.rc1320527007@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev> <254149.rc1320527007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#discussion_r1320566573
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1224,6 +1224,7 @@ mapAliases ({
>    nomad_1_3 = throw "nomad_1_3 has been removed because it's outdated. Use a a newer version instead"; # Added 2023-09-02
>    nordic-polar = throw "nordic-polar was removed on 2021-05-27, now integrated in nordic"; # Added 2021-05-27
>    noto-fonts-cjk = noto-fonts-cjk-sans; # Added 2021-12-16
> +  noto-fonts-emoji = throw "'noto-fonts-emoji' was renamed to 'noto-fonts-color-emoji'";

That's also valid; I was merely concerned that the “deprecation warning” would hang around forever, as there are some from early 2018 in there.

However I just saw old aliases are supposed to automatically be removed by a script, so I guess it's mostly a question of getting people to run it.  :+1:
