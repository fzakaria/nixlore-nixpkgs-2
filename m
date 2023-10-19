From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Thu, 19 Oct 2023 14:27:44 +0000
Message-ID: <255675.rc1365640105@nixpkgs.nixlore.dev>
In-Reply-To: <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev> <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#discussion_r1365640105
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +    style = mkOption {
> +      type = types.str;
> +      default = "breeze";
> +      description = mdDoc ''
> +        Set the style for Dolphin.
> +
> +        This option should be used with `stylePackages` together.

```suggestion
        This option should be used together with {option}`stylePackages`.
```
