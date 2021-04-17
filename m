From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: add support for IPv6
Date: Sat, 17 Apr 2021 17:31:43 +0000
Message-ID: <119713.rc615281342@nixpkgs.nixlore.dev>
In-Reply-To: <119713.patch.21f41d8b3387@nixpkgs.nixlore.dev>
References: <119713@nixpkgs.nixlore.dev> <119713.patch.21f41d8b3387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119713#discussion_r615281342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -116,7 +117,16 @@ with lib;
> [...]
>          description = ''
> -          Whether to use to use SSL/TLS to connect to dynamic DNS provider.
> +          Whether to use SSL/TLS to connect to dynamic DNS provider.
> +        '';
> +      };
> +
> +
> +      ipv6 = mkOption {

```suggestion
      };

      ipv6 = mkOption {
```
