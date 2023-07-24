From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 22:29:21 +0000
Message-ID: <245250.rc1272821934@nixpkgs.nixlore.dev>
In-Reply-To: <245250@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272821934
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/gpt.nix b/nixos/modules/image/gpt.nix
> @@ -0,0 +1,199 @@
> [...]
> +    name = lib.mkOption {
> +      type = lib.types.str;
> +      description = lib.mdDoc "The name of the image.";
> +    };
> +
> +    seed = lib.mkOption {
> +      type = with lib.types; nullOr str;
> +      default = "0867da16-f251-457d-a9e8-c31f9a3c220b";

How is this UUID chosen? Please add a comment.
