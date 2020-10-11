From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tools: add desktopConfiguration option (to seed configuration into configuration.nix)
Date: Sun, 11 Oct 2020 07:51:44 +0000
Message-ID: <100199.rc502880192@nixpkgs.nixlore.dev>
In-Reply-To: <100199.rc502880080@nixpkgs.nixlore.dev>
References: <100199@nixpkgs.nixlore.dev> <100199.rc502880080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100199#discussion_r502880192
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -78,24 +78,42 @@ in
> [...]
> -      splice in the boot loader configuration.
> -    '';
> +    desktopConfiguration = mkOption {
> +      internal = true;
> +      type = types.str;
> +      default = "";
> +      description = ''
> +        Text to preseed tho desktop configuration that <literal>nixos-generate-config</literal>

rite tho. will fix
