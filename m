From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update repo.json with a new strategy to expire
Date: Fri, 12 May 2023 14:03:24 +0000
Message-ID: <227666.rc1192423190@nixpkgs.nixlore.dev>
In-Reply-To: <227666.rc1189133338@nixpkgs.nixlore.dev>
References: <227666@nixpkgs.nixlore.dev> <227666.rc1189133338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227666#discussion_r1192423190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/mkrepo.sh b/pkgs/development/mobile/androidenv/mkrepo.sh
> @@ -6,14 +6,16 @@ set -e
> [...]
>      --images ./xml/android-tv-sys-img2-1.xml \
>      --images ./xml/android-wear-cn-sys-img2-1.xml \
>      --images ./xml/android-wear-sys-img2-1.xml \
>      --images ./xml/google_apis-sys-img2-1.xml \
>      --images ./xml/google_apis_playstore-sys-img2-1.xml \
> -    --addons ./xml/addon2-1.xml > repo.json
> +    --addons ./xml/addon2-1.xml \
> +         > repo.json

sponge is part of moreutils

```
 ▶ nix-locate bin/sponge
moreutils.out                                    18,400 x /nix/store/5zh3jp0q5w108111ppcwjxrpbxsy3wsl-moreutils-0.67/bin/sponge
```
