From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulsion: init at 7.2
Date: Mon, 28 Dec 2020 22:20:08 +0000
Message-ID: <107831.rc549504371@nixpkgs.nixlore.dev>
In-Reply-To: <107831.patch.b4a9a5ad71e7@nixpkgs.nixlore.dev>
References: <107831@nixpkgs.nixlore.dev> <107831.patch.b4a9a5ad71e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107831#discussion_r549504371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/emulsion/default.nix b/pkgs/applications/graphics/emulsion/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +                  darwin.apple_sdk.frameworks.AppKit
> +                  darwin.apple_sdk.frameworks.CoreGraphics
> +                  darwin.apple_sdk.frameworks.CoreServices
> +                  darwin.apple_sdk.frameworks.Foundation
> +                  darwin.apple_sdk.frameworks.OpenGL
> +                ];
> +
> +  outputs = [ "out" ];

```suggestion
```

This only needs to be set if it include more than $out IIRC.
