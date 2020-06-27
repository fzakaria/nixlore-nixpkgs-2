From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undervolt: clarify that the service is unofficial
Date: Sat, 27 Jun 2020 12:18:04 +0000
Message-ID: <91666.rc446519022@nixpkgs.nixlore.dev>
In-Reply-To: <91666.patch.2c7402b54d3c@nixpkgs.nixlore.dev>
References: <91666@nixpkgs.nixlore.dev> <91666.patch.2c7402b54d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91666#discussion_r446519022
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -25,8 +25,10 @@ let
>  in
>  {
>    options.services.undervolt = {
> -    enable = mkEnableOption
> -      "Intel CPU undervolting service (WARNING: may permanently damage your hardware!)";
> +    enable = mkEnableOption ''
> +       Undervolting service for Intel CPUs
> +       (WARNING: Not officially endorsed by Intel and may permanently damage your hardware! Use at your own risk.)

```suggestion

       Warning: This service is not endorsed by Intel and may permanently damage your hardware. Use at your own risk!
```
