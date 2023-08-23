From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safecloset: init at 1.3.0
Date: Wed, 23 Aug 2023 19:37:59 +0000
Message-ID: <250860.rc1303463355@nixpkgs.nixlore.dev>
In-Reply-To: <250860.patch.ebcc9d17c221@nixpkgs.nixlore.dev>
References: <250860@nixpkgs.nixlore.dev> <250860.patch.ebcc9d17c221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250860#discussion_r1303463355
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/safecloset/default.nix b/pkgs/applications/misc/safecloset/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-geZoqfPgYUd4X903EM7+gq/VPvIClAmlC0nkqWriB0M=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.AppKit
> +  ] ++ lib.optionals stdenv.isLinux [
> +    xorg.libxcb

```suggestion
    libxcb
```
