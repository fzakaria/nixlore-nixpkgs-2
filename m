From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Fri, 04 Mar 2022 22:03:36 +0000
Message-ID: <158605.rc819947297@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815500663@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815500663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r819947297
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-synapse.nix b/nixos/modules/services/matrix/matrix-synapse.nix
> @@ -0,0 +1,768 @@
> [...]
> +  options = {
> +    services.matrix-synapse = {
> +      enable = mkEnableOption "matrix.org synapse";
> +
> +      configFile = mkOption {
> +        type = types.str;
> +        default = configFile;
> +        readOnly = true;

Oh... that was from me :sweat_smile: 
Yeah I guess that this was the case %)
