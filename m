From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: add package and enableKepubify options
Date: Sun, 27 Aug 2023 03:56:43 +0000
Message-ID: <251597.rc1306595057@nixpkgs.nixlore.dev>
In-Reply-To: <251597.patch.2c622185a7f9@nixpkgs.nixlore.dev>
References: <251597@nixpkgs.nixlore.dev> <251597.patch.2c622185a7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251597#discussion_r1306595057
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
> @@ -73,6 +80,14 @@ in
> [...]
>  
> +        enableKepubify = mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = lib.mdDoc ''
> +            Configure path to Kepubify for kepub conversion support.
> +          '';
> +        };

```suggestion
        enableKepubify = mkEnableOption (lib.mdDoc "kebup conversion support");
```
