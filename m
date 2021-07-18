From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hockeypuck: init at 2.1.0
Date: Sun, 18 Jul 2021 12:59:45 +0000
Message-ID: <130528.rc671839243@nixpkgs.nixlore.dev>
In-Reply-To: <130528.patch.09a49354b6da@nixpkgs.nixlore.dev>
References: <130528@nixpkgs.nixlore.dev> <130528.patch.09a49354b6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130528#discussion_r671839243
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/hockeypuck.nix b/nixos/modules/services/security/hockeypuck.nix
> @@ -0,0 +1,73 @@
> [...]
> +  meta.maintainers = with lib.maintainers; [ etu ];
> +
> +  options.services.hockeypuck = {
> +    enable = lib.mkEnableOption "Hockeypuck OpenPGP Key Server";
> +
> +    port = lib.mkOption {
> +      default = 11371;
> +      type = lib.types.ints.u16;

`lib.types.port` is also available.
