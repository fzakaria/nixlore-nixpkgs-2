From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar: init at unstable-2021-01-12
Date: Sat, 27 Jun 2020 18:07:42 +0000
Message-ID: <91677.rc446551661@nixpkgs.nixlore.dev>
In-Reply-To: <91677@nixpkgs.nixlore.dev>
References: <91677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91677#discussion_r446551661
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/polar.nix b/nixos/modules/programs/polar.nix
> @@ -0,0 +1,28 @@
> [...]
> +    programs.polar = {
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Whether to install polar with udev rules.
> +        '';
> +      };

```suggestion
      enable = mkEnableOption "Whether to install polar with udev rules.";
```
