From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] done: init at 0.1.7
Date: Sun, 28 May 2023 07:57:31 +0000
Message-ID: <234547.rc1208412017@nixpkgs.nixlore.dev>
In-Reply-To: <234547.patch.7f7f9c1e44ac@nixpkgs.nixlore.dev>
References: <234547@nixpkgs.nixlore.dev> <234547.patch.7f7f9c1e44ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234547#discussion_r1208412017
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/done/default.nix b/pkgs/applications/misc/done/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  buildInputs = [
> +    gdk-pixbuf
> +    gtk4
> +    libadwaita
> +    openssl
> +    sqlite
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.IOKit

```suggestion
    darwin.apple_sdk.frameworks.IOKit
    darwin.apple_sdk.frameworks.Foundation
```
this dependency is missing.
