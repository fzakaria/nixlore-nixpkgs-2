From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages: update
Date: Tue, 07 Mar 2023 10:28:38 +0000
Message-ID: <219929.rc1127655225@nixpkgs.nixlore.dev>
In-Reply-To: <219929.rc1127641687@nixpkgs.nixlore.dev>
References: <219929@nixpkgs.nixlore.dev> <219929.rc1127641687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219929#discussion_r1127655225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/25.json b/pkgs/servers/nextcloud/packages/25.json
> @@ -80,19 +90,19 @@
>      ]
>    },
>    "mail": {
> -    "sha256": "161ksx7g32fkpwxq3vij2vw6sxblv7xrxggsxnx2wj14ik3wxclv",
> -    "url": "https://github.com/nextcloud-releases/mail/releases/download/v2.3.0-alpha.4/mail-v2.3.0-alpha.4.tar.gz",
> -    "version": "2.3.0-alpha.4",
> +    "sha256": "0sk19y9iwnbw6ci4hq9xxrn5qgnlgqlb5hpzc50i706s1z5n9cmc",
> +    "url": "https://github.com/nextcloud-releases/mail/releases/download/v2.2.4/mail-v2.2.4.tar.gz",

before it was an alpha release and I assume it got pulled from the store. Otherwise the updater script needs to be double checked.

There seems to be a few other apps which pulled in rc's/alphas. I am not sure if that it intended.
