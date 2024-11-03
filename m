From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 03 Nov 2024 13:49:15 +0000
Message-ID: <216245.rc1826987114@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1826987114
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy/default.nix b/nixos/modules/services/security/howdy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +{
> +  options = {
> +    services.howdy = {
> +      enable = lib.mkEnableOption "" // {
> +        description = ''
> +          Howdy and PAM module for face recognition. See
> +          `services.linux-enable-ir-emitter` for enabling the IR emitter support.
> +        '';

In this case it won't have "Whether to enable" added
