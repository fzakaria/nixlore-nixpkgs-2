From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: init
Date: Tue, 15 Nov 2022 21:28:21 +0000
Message-ID: <197373.rc1023275321@nixpkgs.nixlore.dev>
In-Reply-To: <197373.patch.3e08eb3449a0@nixpkgs.nixlore.dev>
References: <197373@nixpkgs.nixlore.dev> <197373.patch.3e08eb3449a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197373#discussion_r1023275321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/README.md b/pkgs/servers/nextcloud/packages/README.md
> @@ -0,0 +1,44 @@
> [...]
> +
> +The app must be available in the official
> +[Nextcloud app store](https://apps.nextcloud.com).
> +https://apps.nextcloud.com. The id corresponds to the last part in the app url,
> +for example `breezedark` for the app with the url
> +`https://apps.nextcloud.com/apps/breezedark`.
> +
> +To regenerate the nixpkgs nextcloudPackages set, run:

Why do we not generate this from the webstore completely automated?
