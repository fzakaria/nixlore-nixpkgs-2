From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 02:21:29 +0000
Message-ID: <244907.rc1482337427@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271353687@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271353687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1482337427
X-GitHub-Login: RaitoBezarius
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

Yep, I moved to something closer to option type merging if needed at all.
