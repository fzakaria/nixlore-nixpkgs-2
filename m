From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.4.2 -> 4.4.3
Date: Sat, 14 Oct 2023 17:21:48 +0000
Message-ID: <259899.rc1359494560@nixpkgs.nixlore.dev>
In-Reply-To: <259899.rc1358960067@nixpkgs.nixlore.dev>
References: <259899@nixpkgs.nixlore.dev> <259899.rc1358960067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259899#discussion_r1359494560
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
> @@ -13,79 +13,82 @@
> [...]
> +        --suffix PATH : "${binPath}" \
> +        --add-flags "--ozone-platform-hint=auto" \
> +        --add-flags $out/lib/node_modules/webcord/
> +
> +      runHook postInstall
> +    '';
> +
> +  desktopItems = makeDesktopItem {

It's implemented as a bash array and works fine as a single item
