From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go-camo: init
Date: Sat, 25 Jun 2022 18:12:30 +0000
Message-ID: <179034.rc906710138@nixpkgs.nixlore.dev>
In-Reply-To: <179034.patch.2eed715fbfd0@nixpkgs.nixlore.dev>
References: <179034@nixpkgs.nixlore.dev> <179034.patch.2eed715fbfd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179034#discussion_r906710138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-camo.nix b/nixos/modules/services/networking/go-camo.nix
> @@ -0,0 +1,52 @@
> [...]
> +      default = null;
> +      description = "Address:Port to bind to for HTTP (default: 0.0.0.0:8080)";
> +      apply = v: optionalString (v != null) "--listen=${v}";
> +    };
> +    sslListen = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      description = "Address:Port to bind to for HTTPS/SSL/TLS";

```suggestion
      description = "Address:Port to bind to for HTTPS";
```
