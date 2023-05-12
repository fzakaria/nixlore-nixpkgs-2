From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update repo.json with a new strategy to expire
Date: Fri, 12 May 2023 15:02:31 +0000
Message-ID: <227666.rc1192490352@nixpkgs.nixlore.dev>
In-Reply-To: <227666.rc1189133338@nixpkgs.nixlore.dev>
References: <227666@nixpkgs.nixlore.dev> <227666.rc1189133338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227666#discussion_r1192490352
X-GitHub-Login: hadilq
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

Thanks, fixed in https://github.com/NixOS/nixpkgs/pull/227666/commits/de2679819e0ab01b9488b151efe4a2d433f1fa25 It also solved the problem with empty stdin above!
