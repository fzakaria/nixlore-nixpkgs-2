From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Tue, 12 Jan 2021 11:38:26 +0000
Message-ID: <109035.rc555707389@nixpkgs.nixlore.dev>
In-Reply-To: <109035.rc555704313@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.rc555704313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r555707389
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -511,7 +533,6 @@ in {
>          pools.nextcloud = {
>            user = "nextcloud";
>            group = "nextcloud";
> -          phpOptions = phpOptionsStr;

I took this commit from @aanderse . I don't know whether it is correct. It worked on my server, but I didn't tweak this setting.
