From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nextcloud26: init at 26.0.0
Date: Wed, 22 Mar 2023 18:43:26 +0000
Message-ID: <222372.rc1145262559@nixpkgs.nixlore.dev>
In-Reply-To: <222372.rc1143691063@nixpkgs.nixlore.dev>
References: <222372@nixpkgs.nixlore.dev> <222372.rc1143691063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222372#discussion_r1145262559
X-GitHub-Login: Ma27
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

Agreed.
