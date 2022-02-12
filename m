From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cloudflared: init
Date: Sat, 12 Feb 2022 17:45:00 +0000
Message-ID: <141330.rc805185863@nixpkgs.nixlore.dev>
In-Reply-To: <141330.rc730252278@nixpkgs.nixlore.dev>
References: <141330@nixpkgs.nixlore.dev> <141330.rc730252278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141330#discussion_r805185863
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -0,0 +1,58 @@
> [...]
> +in
> +{
> +  meta.maintainers = with maintainers; [ pmc ];
> +
> +  options = {
> +    services.cloudflared = {
> +      enable = mkEnableOption "cloudflared";
> +      package = mkOption {

There are many other `*.package` options with the same semantics: https://search.nixos.org/options?query=package

Is there any normative source for preferring overlays over a `.package` option?
