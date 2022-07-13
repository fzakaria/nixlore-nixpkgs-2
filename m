From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Wed, 13 Jul 2022 15:12:28 +0000
Message-ID: <181347.rc920201082@nixpkgs.nixlore.dev>
In-Reply-To: <181347.rc920078957@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev> <181347.rc920078957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#discussion_r920201082
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -63,6 +63,110 @@ in
>          };
>        };
>      };
> +    qcnl.settings = mkOption {

Let's do it, yes
