From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Thu, 04 Jan 2024 00:19:18 +0000
Message-ID: <243050.rc1441141202@nixpkgs.nixlore.dev>
In-Reply-To: <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1441141202
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,197 @@
> [...]
> +        example = true;
> +        description = lib.mdDoc "Enable API keys database.";
> +      };
> +      disableWebUI = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        example = true;
> +        description = lib.mdDoc "Disable web ui.";

suggestion: just for consistency sake with so many other `enableXYZ`/`disableXYZ` options in nixpkgs.

```suggestion
        description = lib.mdDoc "Whether to enable the API keys database.";
      };
      disableWebUI = lib.mkOption {
        type = lib.types.bool;
        default = false;
        example = true;
        description = lib.mdDoc "Whether to disable the Web UI.";
```
