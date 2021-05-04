From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Tue, 04 May 2021 20:27:12 +0000
Message-ID: <114419.rc626083718@nixpkgs.nixlore.dev>
In-Reply-To: <114419.rc615410566@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.rc615410566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r626083718
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservices/default.nix b/nixos/modules/services/misc/matrix-appservices/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +in
> +{
> +  options = {
> +    services.matrix-appservices = {
> +      services = mkOption {
> +        type = types.attrsOf asOpts;
> +        default = {};
> +        example = ''

fixed
