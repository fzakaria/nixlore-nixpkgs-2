From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sat, 09 Sep 2023 09:39:13 +0000
Message-ID: <254149.rc1320527007@nixpkgs.nixlore.dev>
In-Reply-To: <254149.patch.c7423cd7343d@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev> <254149.patch.c7423cd7343d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#discussion_r1320527007
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1224,6 +1224,7 @@ mapAliases ({
>    nomad_1_3 = throw "nomad_1_3 has been removed because it's outdated. Use a a newer version instead"; # Added 2023-09-02
>    nordic-polar = throw "nordic-polar was removed on 2021-05-27, now integrated in nordic"; # Added 2021-05-27
>    noto-fonts-cjk = noto-fonts-cjk-sans; # Added 2021-12-16
> +  noto-fonts-emoji = throw "'noto-fonts-emoji' was renamed to 'noto-fonts-color-emoji'";

why not make an alias (possibly with a warning)?
