From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Sat, 04 Dec 2021 03:00:21 +0000
Message-ID: <147786.rc762376762@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#discussion_r762376762
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/asusctl.nix b/nixos/modules/services/misc/asusctl.nix
> @@ -0,0 +1,32 @@
> [...]
> +{
> +  ###### interface
> +
> +  options = {
> +    services.asusctl = {
> +      enable = mkOption {
> +        description = ''
> +          Enable this option to enable control of Asus laptop specifics with asusctl.

This phrasing reads a bit oddly to me.
