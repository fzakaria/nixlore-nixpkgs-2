From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 23:43:31 +0000
Message-ID: <148186.rc761547953@nixpkgs.nixlore.dev>
In-Reply-To: <148186.rc761545610@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.rc761545610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761547953
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/make-image.nix b/nixos/modules/virtualisation/make-image.nix
> @@ -0,0 +1,81 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.virtualisation.image;
> +in
> +{
> +  options = {
> +    virtualisation.image = {

I don't actually understand this, what does types.package do there?
