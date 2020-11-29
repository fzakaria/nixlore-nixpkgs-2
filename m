From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vector: add module
Date: Sun, 29 Nov 2020 12:45:23 +0000
Message-ID: <103393.rc532204851@nixpkgs.nixlore.dev>
In-Reply-To: <103393.patch.627dfecaddb7@nixpkgs.nixlore.dev>
References: <103393@nixpkgs.nixlore.dev> <103393.patch.627dfecaddb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103393#discussion_r532204851
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
> @@ -0,0 +1,61 @@
> [...]
> +  options.services.vector = {
> +    enable = mkEnableOption "Vector";
> +
> +    journaldAccess = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enable Vector to access journald

Missing trailing period.
