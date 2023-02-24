From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: support SSE-C for S3 primary storage
Date: Fri, 24 Feb 2023 01:29:25 +0000
Message-ID: <217515.rc1116412549@nixpkgs.nixlore.dev>
In-Reply-To: <217515.patch.a2eeaddea212@nixpkgs.nixlore.dev>
References: <217515@nixpkgs.nixlore.dev> <217515.patch.a2eeaddea212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217515#discussion_r1116412549
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -514,6 +514,30 @@ in {
>                `http://hostname.domain/bucket` instead.
>              '';
>            };
> +          useSseC = mkOption {

This option should not exist, rather use whether sseCKeyFile is unset or set
