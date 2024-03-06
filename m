From: "kescherCode" <kescherCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make kbrequest target configurable
Date: Wed, 06 Mar 2024 20:44:34 +0000
Message-ID: <181783.rc1515132449@nixpkgs.nixlore.dev>
In-Reply-To: <181783.rc1510931931@nixpkgs.nixlore.dev>
References: <181783@nixpkgs.nixlore.dev> <181783.rc1510931931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181783#discussion_r1515132449
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -285,6 +285,15 @@ in
>        '';
>      };
>  
> +    systemd.kbrequestUnit = mkOption {
> +      default = "rescue.target";
> +      type = types.str;
> +      example = "rescue.target";

```suggestion
      example = "/dev/null";
```
