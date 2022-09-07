From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Wed, 07 Sep 2022 21:27:28 +0000
Message-ID: <190172.rc965314736@nixpkgs.nixlore.dev>
In-Reply-To: <190172.patch.0b204f0c2894@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev> <190172.patch.0b204f0c2894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#discussion_r965314736
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -0,0 +1,247 @@
> [...]
> +        description = "Database table prefix for FreshRSS.";
> +        example = "freshrss";
> +      };
> +    };
> +
> +    dataDir = mkOption {
> +      type = types.str;
> +      default = "/var/lib/freshrss/";

```suggestion
      default = "/var/lib/freshrss";
```
