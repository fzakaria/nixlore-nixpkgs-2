From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: improve docs
Date: Tue, 25 Jan 2022 18:10:22 +0000
Message-ID: <153219.rc791991800@nixpkgs.nixlore.dev>
In-Reply-To: <153219.patch.9a303957b927@nixpkgs.nixlore.dev>
References: <153219@nixpkgs.nixlore.dev> <153219.patch.9a303957b927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153219#discussion_r791991800
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -31,7 +31,7 @@ in
>  {
>    options = {
>      services.miniflux = {
> -      enable = mkEnableOption "miniflux";
> +      enable = mkEnableOption "miniflux and creates a local postgres database for it.";

Trailing period is redundant because `mkEnableOption` includes a trailing.
