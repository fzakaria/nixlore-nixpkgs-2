From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use `types.port` and `mkEnableOption` in nixos modules
Date: Thu, 10 Nov 2022 04:37:51 +0000
Message-ID: <200440.rc1018644761@nixpkgs.nixlore.dev>
In-Reply-To: <200440.patch.b4674b39c192@nixpkgs.nixlore.dev>
References: <200440@nixpkgs.nixlore.dev> <200440.patch.b4674b39c192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200440#discussion_r1018644761
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
> @@ -3,7 +3,7 @@
>  with lib;
>  {
>    options.hardware.wooting.enable =
> -    mkEnableOption (lib.mdDoc "Enable support for Wooting keyboards");
> +    mkEnableOption (lib.mdDoc "Support for Wooting keyboards");

```suggestion
    mkEnableOption (lib.mdDoc "support for Wooting keyboards");
```
