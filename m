From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Thu, 28 Dec 2023 19:19:29 +0000
Message-ID: <212430.rc1437844003@nixpkgs.nixlore.dev>
In-Reply-To: <212430.patch.02ebf149d53e@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev> <212430.patch.02ebf149d53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#discussion_r1437844003
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -47,6 +47,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    The `nimPackages` and `nim2Packages` sets have been removed.
>    See https://nixos.org/manual/nixpkgs/unstable#nim for more information.
>  
> +- Following options of the Nextcloud module are now covered by `extraOptions` and should be migrated: `logLevel` (now `extraOptions.loglevel`), `logType` (`extraOptions.log_type`), `defaultPhoneRegion` (`extraOptions.default_phone_region`), `overwriteProtocol` (`extraOptions.overwriteProtocol`), `skeletonDirectory` (`extraOptions.skeletondirectory`), `globalProfiles` (`extraOptions.profile.enabled`), `extraTrustedDomains` (`extraOptions.trusted_domains`) and `trustedProxies` (`èxtraOptions.trusted_proxies`).

How about "the following options of the Nextcloud module were moved into [`services.nextcloud.extraOptions`](#opt-services.nextcloud.extraOptions) and match the upstream option names"?
