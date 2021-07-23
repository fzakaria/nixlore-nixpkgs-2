From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Fri, 23 Jul 2021 08:47:49 +0000
Message-ID: <130827.rc675402848@nixpkgs.nixlore.dev>
In-Reply-To: <130827.patch.27585b98971f@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev> <130827.patch.27585b98971f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#discussion_r675402848
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -113,10 +122,10 @@ in mkDerivation rec {
> [...]
>      '';
> -    license = licenses.gpl3;
> +    license = licenses.gpl3Only;
>      platforms = platforms.linux;
>      homepage = "https://desktop.telegram.org/";
> -    changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v{version}";
> -    maintainers = with maintainers; [ primeos abbradar ];
> +    changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v${version}";

Thanks for fixing that embarrassing mistake btw :) Seems like I never tested/noticed it... :o
