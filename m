From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Sat, 05 Nov 2022 13:55:58 +0000
Message-ID: <180598.rc1014638987@nixpkgs.nixlore.dev>
In-Reply-To: <180598.patch.85f088766267@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.patch.85f088766267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r1014638987
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,96 @@
> [...]
> +        '';
> +      };
> +    };
> +
> +    smtps = {
> +      port = mkOption {
> +        type = types.port;
> +        default = 445;

Typo? The default SMTPS port is 465.
