From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Rename option disableImagemagick to enableImagemagick
Date: Thu, 22 Apr 2021 11:41:50 +0000
Message-ID: <120125.rc618324350@nixpkgs.nixlore.dev>
In-Reply-To: <120125.patch.8122221c9b90@nixpkgs.nixlore.dev>
References: <120125@nixpkgs.nixlore.dev> <120125.patch.8122221c9b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120125#discussion_r618324350
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -63,6 +63,9 @@ in {
>        Further details about this can be found in the `Nextcloud`-section of the NixOS-manual
>        (which can be openend e.g. by running `nixos-help`).
>      '')
> +    (mkRemovedOptionModule [ "services" "nextcloud" "disableImagemagick" ] ''

This never made it into a stable release so you don't need this.
