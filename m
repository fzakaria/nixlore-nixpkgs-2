From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sat, 22 Jul 2023 22:09:52 +0000
Message-ID: <244907.rc1271353687@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271353687
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
> @@ -0,0 +1,69 @@
> [...]
> +            description = lib.mdDoc "A string describing the bootloader name";
> +          };
> +          script = mkOption {
> +            type = types.package;
> +            description = lib.mdDoc "An executable script that ...";
> +          };
> +        };
> +      }));

this looks like you really want to use submodule type merging instead (like filesystems already do)
