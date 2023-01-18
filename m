From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-resolved: add mdns support option
Date: Wed, 18 Jan 2023 20:21:43 +0000
Message-ID: <211169.rc1074035882@nixpkgs.nixlore.dev>
In-Reply-To: <211169.patch.eb8bfbe4f9b0@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev> <211169.patch.eb8bfbe4f9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169#discussion_r1074035882
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -48,6 +48,20 @@ in
>        '';
>      };
>  
> +    services.resolved.mdns = mkOption {
> +      default = "true";
> +      example = "false";

```suggestion
      default = "false";
      example = "true";
```
