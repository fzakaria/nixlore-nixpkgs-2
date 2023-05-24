From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: update
Date: Wed, 24 May 2023 11:59:15 +0000
Message-ID: <232232.rc1203986460@nixpkgs.nixlore.dev>
In-Reply-To: <232232.rc1195250531@nixpkgs.nixlore.dev>
References: <232232@nixpkgs.nixlore.dev> <232232.rc1195250531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232232#discussion_r1203986460
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/25.json b/pkgs/servers/nextcloud/packages/25.json
> @@ -10,29 +10,29 @@
> [...]
>    },
>    "calendar": {
> -    "sha256": "0xhrpadzz73rdjyk4y1xm5hwc6k104rlpp9nmw08pq8phpfs12qa",
> -    "url": "https://github.com/nextcloud-releases/calendar/releases/download/v4.3.3/calendar-v4.3.3.tar.gz",
> -    "version": "4.3.3",
> +    "sha256": "154xw925v8wipl472vpksiccf1jnic615add6v1zzaxwqwclhjrv",
> +    "url": "https://github.com/nextcloud-releases/calendar/releases/download/v4.4.0-beta1/calendar-v4.4.0-beta1.tar.gz",
> +    "version": "4.4.0-beta.1",

Tracked the issue here https://nixos.wiki/wiki/Nextcloud#Known_issues , upstream https://github.com/helsinki-systems/nc4nix/issues/4 and trying to create a PR for it to fix it :)
