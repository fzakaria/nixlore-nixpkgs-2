From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vk-messenger:_5.0.1_=E2=86=92_5.2.3,_enable_on_?= =?utf-8?q?darwin?=
Date: Thu, 05 Nov 2020 17:08:12 +0000
Message-ID: <102927.rc518214354@nixpkgs.nixlore.dev>
In-Reply-To: <102927.rc518185251@nixpkgs.nixlore.dev>
References: <102927@nixpkgs.nixlore.dev> <102927.rc518185251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102927#discussion_r518214354
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix b/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix
> @@ -1,54 +1,74 @@
> [...]
>      };
>      x86_64-linux = fetchurl {
>        url = "https://desktop.userapi.com/rpm/master/vk-${version}.x86_64.rpm";
> -      sha256 = "01vvmia2qrxvrvavk9hkkyvfg4pg15m01grwb28884vy4nqw400y";
> +      sha256 = "0619qsyd499iqfzwi3fx9w5ww8lygl9vq1m4ax9kj09ydcm45r2c";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://desktop.userapi.com/mac/master/vk.dmg";

@sikmir I suppose they just slip away the review. Nix really doesn't support non-fixed schemes.
And actually correct url for medio should be http://dotcolon.net/download/fonts/medio_0200.zip
