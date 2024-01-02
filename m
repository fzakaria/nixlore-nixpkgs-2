From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Tue, 02 Jan 2024 10:40:17 +0000
Message-ID: <212430.rc1439330104@nixpkgs.nixlore.dev>
In-Reply-To: <212430.rc1439097519@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev> <212430.rc1439097519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#discussion_r1439330104
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -94,6 +94,22 @@ in {
> [...]
> +    (mkRenamedOptionModule
> +      [ "services" "nextcloud" "config" "defaultPhoneRegion" ] [ "services" "nextcloud" "extraOptions" "default_phone_region" ])
> +    (mkRenamedOptionModule
> +      [ "services" "nextcloud" "config" "overwriteProtocol" ] [ "services" "nextcloud" "extraOptions" "overwriteprotocol" ])
> +    (mkRenamedOptionModule
> +      [ "services" "nextcloud" "skeletonDirectory" ] [ "services" "nextcloud" "extraOptions" "skeletondirectory" ])
> +    (mkRenamedOptionModule
> +      [ "services" "nextcloud" "config" "globalProfiles" ] [ "services" "nextcloud" "extraOptions" "profile.enabled" ])

Oof good catch!
Do you have some time to file a patch for that?
Otherwise I'll try to do it soonish :)
