From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nextcloud26: init at 26.0.0
Date: Tue, 21 Mar 2023 16:35:51 +0000
Message-ID: <222372.rc1143691063@nixpkgs.nixlore.dev>
In-Reply-To: <222372.patch.cbc539c19fb9@nixpkgs.nixlore.dev>
References: <222372@nixpkgs.nixlore.dev> <222372.patch.cbc539c19fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222372#discussion_r1143691063
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -747,7 +748,8 @@ in {
>                `pkgs.nextcloud`.
>              ''
>            else if versionOlder stateVersion "22.11" then nextcloud24
> -          else nextcloud25
> +          else if versionOlder stateVersion "23.05" then nextcloud25

I feel like the logic is fine.
