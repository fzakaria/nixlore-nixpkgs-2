From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ksnip: init at 1.9.1
Date: Sun, 19 Sep 2021 15:55:00 +0000
Message-ID: <138064.rc711765241@nixpkgs.nixlore.dev>
In-Reply-To: <138064.rc711709886@nixpkgs.nixlore.dev>
References: <138064@nixpkgs.nixlore.dev> <138064.rc711709886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138064#discussion_r711765241
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ksnip/default.nix b/pkgs/tools/misc/ksnip/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      - Tabs for screenshots and images.
> +      - Open existing images via dialog, drag-and-drop or paste from clipboard.
> +      - Run as single instance application (secondary instances send cli parameter to primary instance).
> +      - Pin screenshots in frameless windows that stay atop other windows.
> +      - User-defined actions for taking screenshot and post-processing.
> +      - Many configuration options.
> +    '';
> +    license = licenses.gpl2;

Sometimes the README states whether the project is licensed GPL2 or GPL2+. In this case it didn't, so I checked one of the source files:

https://github.com/ksnip/ksnip/blob/23710265fe604a28992c70a554cacb13d49e8196/src/main.cpp#L7

which contains:

```
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
```
"(at your option) any later version" imples `gpl2Plus`.
