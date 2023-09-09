From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sat, 09 Sep 2023 16:58:09 +0000
Message-ID: <230380.rc1320608575@nixpkgs.nixlore.dev>
In-Reply-To: <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1320608575
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,158 @@
> [...]
> +            "S2_AccessControl": "CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC",
> +            "S0_Legacy": "DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD"
> +          }
> +        }
> +      '';
> +    };
> +
> +    extraConfig = mkOption {

According to https://github.com/NixOS/rfcs/pull/42 this should probably just be called `settings`.
