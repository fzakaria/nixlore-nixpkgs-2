From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Mon, 03 Jul 2023 11:29:02 +0000
Message-ID: <238777.rc1250740365@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1250706281@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1250706281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1250740365
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,138 @@
> [...]
> +          {
> +            name = "esdm_inter_es_hook";
> +            patch = "${cfg.package}/share/linux_esdm_es/0002-ESDM-interrupt-entropy-source-hooks_6.4.patch";
> +          }
> +        ];
> +      })
> +
> +      #need the following lines for NixOS to recongnize, that it indeed should start these services

Done.
