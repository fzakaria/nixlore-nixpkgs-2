From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Tue, 12 Jan 2021 11:51:11 +0000
Message-ID: <109035.rc555714139@nixpkgs.nixlore.dev>
In-Reply-To: <109035.rc555704313@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.rc555704313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r555714139
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -511,7 +533,6 @@ in {
>          pools.nextcloud = {
>            user = "nextcloud";
>            group = "nextcloud";
> -          phpOptions = phpOptionsStr;

@Ma27 as you can see it is applied twice. I looked and confirmed duplicate config was generated.
