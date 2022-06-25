From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go-camo: init
Date: Sat, 25 Jun 2022 18:13:17 +0000
Message-ID: <179034.rc906710177@nixpkgs.nixlore.dev>
In-Reply-To: <179034.patch.2eed715fbfd0@nixpkgs.nixlore.dev>
References: <179034@nixpkgs.nixlore.dev> <179034.patch.2eed715fbfd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179034#discussion_r906710177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-camo.nix b/nixos/modules/services/networking/go-camo.nix
> @@ -0,0 +1,52 @@
> [...]
> +      default = null;
> +      description = "SSL private key path";
> +      apply = v: optionalString (v != null) "--ssl-key=${v}";
> +    };
> +    sslCert = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = "SSL certificate path";

```suggestion
      description = "Path to TLS certificate";
```
