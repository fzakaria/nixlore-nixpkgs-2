From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Sun, 01 Dec 2024 10:05:42 +0000
Message-ID: <97152.rc1864808346@nixpkgs.nixlore.dev>
In-Reply-To: <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r1864808346
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,289 @@
> [...]
> +        type = types.package;
> +        default = pkgs.packetbeat;
> +        defaultText = "pkgs.packetbeat";
> +        example = literalExample "pkgs.packetbeat7";
> +        description = ''
> +          The packetbeat package to use
> +        '';
> +      };

```suggestion
      package = mkPackageOption pkgs "packetbeat" { };
```
