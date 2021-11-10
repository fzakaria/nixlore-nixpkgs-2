From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpenWebRX: init, nixos/openwebrx
Date: Wed, 10 Nov 2021 12:43:24 +0000
Message-ID: <145257.rc746550578@nixpkgs.nixlore.dev>
In-Reply-To: <145257.patch.f1020d20fa13@nixpkgs.nixlore.dev>
References: <145257@nixpkgs.nixlore.dev> <145257.patch.f1020d20fa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145257#discussion_r746550578
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/openwebrx.nix b/nixos/modules/services/web-apps/openwebrx.nix
> @@ -0,0 +1,55 @@
> [...]
> +    enable = mkEnableOption "Enable OpenWebRX Web interface for Software-Defined Radios";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.openwebrx;
> +    };
> +
> +    user = mkOption {

As mentioned every option requires a `description`.
