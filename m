From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.mdctl-cli init at 1.0.15
Date: Sat, 16 Oct 2021 18:00:37 +0000
Message-ID: <141835.rc730293909@nixpkgs.nixlore.dev>
In-Reply-To: <141835.patch.2a9f591159ff@nixpkgs.nixlore.dev>
References: <141835@nixpkgs.nixlore.dev> <141835.patch.2a9f591159ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141835#discussion_r730293909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -91,6 +91,24 @@ let
> [...]
> +        gcc
> +        glib
> +        gnumake
> +        libsecret
> +        pkg-config
> +      ] ++ lib.optionals stdenv.isDarwin [
> +        darwin.apple_sdk.frameworks.AppKit
> +        darwin.apple_sdk.frameworks.Security

```suggestion
        AppKit
        Security
```
