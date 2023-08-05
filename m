From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: improve documentation
Date: Sat, 05 Aug 2023 21:39:24 +0000
Message-ID: <247384.rc1285126402@nixpkgs.nixlore.dev>
In-Reply-To: <247384.patch.c7a9f7c13206@nixpkgs.nixlore.dev>
References: <247384@nixpkgs.nixlore.dev> <247384.patch.c7a9f7c13206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247384#discussion_r1285126402
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -170,25 +166,37 @@ in {
> [...]
>      logLevel = mkOption {
>        type = types.ints.between 0 4;
>        default = 2;
> -      description = lib.mdDoc "Log level value between 0 (DEBUG) and 4 (FATAL).";
> +      description = lib.mdDoc ''
> +        Log level value between 0 (DEBUG) and 4 (FATAL).
> +
> +        0 (debug): Log all activity.

When doing a list, you should probably add bullet points here.
