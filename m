From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Thu, 24 Dec 2020 14:13:52 +0000
Message-ID: <107505.rc548541370@nixpkgs.nixlore.dev>
In-Reply-To: <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r548541370
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lotide.nix b/nixos/modules/services/web-apps/lotide.nix
> @@ -0,0 +1,104 @@
> [...]
> +    mediaLocation = mkOption {
> +      default = null;
> +      type = types.string;
> +      description = ''
> +        Directory on disk used for storing uploaded images. If not set, image uploads will be disabled.
> +        Must be created before this service is started.
> +      '';
> +

Nitpick... please remove random empty line.
