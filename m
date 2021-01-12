From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Tue, 12 Jan 2021 11:32:48 +0000
Message-ID: <109035.rc555704313@nixpkgs.nixlore.dev>
In-Reply-To: <109035.patch.0ff63a3fa6f5@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.patch.0ff63a3fa6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r555704313
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -511,7 +533,6 @@ in {
>          pools.nextcloud = {
>            user = "nextcloud";
>            group = "nextcloud";
> -          phpOptions = phpOptionsStr;

Have you confirmed whether this is actually fine?
