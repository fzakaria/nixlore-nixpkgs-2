From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nar-serve: init at 0.3.0
Date: Mon, 17 Aug 2020 10:56:08 +0000
Message-ID: <95420.rc471400652@nixpkgs.nixlore.dev>
In-Reply-To: <95420.patch.d15ece8a7098@nixpkgs.nixlore.dev>
References: <95420@nixpkgs.nixlore.dev> <95420.patch.d15ece8a7098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95420#discussion_r471400652
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nar-serve.nix b/nixos/modules/services/networking/nar-serve.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +      nixCacheURL = mkOption {
> +        type = types.str;
> +        default = "https://cache.nixos.org/";
> +        description = ''
> +          Binary cache URL to connect to.
> +
> +          nar-serve also compatible with nix remote url style, such as:

```suggestion
          The URL format is compatible with the nix remote url style, such as:
```
