From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Thu, 27 Jul 2023 00:34:22 +0000
Message-ID: <245511.rc1275608374@nixpkgs.nixlore.dev>
In-Reply-To: <245511@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r1275608374
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fwenv.nix b/nixos/modules/hardware/fwenv.nix
> @@ -0,0 +1,65 @@
> [...]
> +  options.hardware.fwenv = {
> +    enable = lib.mkEnableOption (lib.mdDoc ''
> +      U-Boot environment access configuration.
> +
> +      Use this to setup access to the U-Boot's environment variables with
> +      generic ubootEnvTools package.
> +    '');
> +    package = lib.mkOption {

Add some spaces after `;`s, like

```suggestion

    package = lib.mkOption {
```
