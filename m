From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: 2.2.1 -> 2.3
Date: Mon, 01 Mar 2021 07:06:22 +0000
Message-ID: <114717.rc584484690@nixpkgs.nixlore.dev>
In-Reply-To: <114717.patch.70ef3914bc72@nixpkgs.nixlore.dev>
References: <114717@nixpkgs.nixlore.dev> <114717.patch.70ef3914bc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114717#discussion_r584484690
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
> @@ -1,34 +1,56 @@
> [...]
> +    gst-plugins-ugly
> +    gst-libav
> +  ]);
> +
>  
> +  # build-utils/docgen/gen.lua:2: module 'lib.lousy.util' not found
> +  # TODO: why is not this the default? The test runner adds
> +  # ';./lib/?.lua;./lib/?/init.lua' to package.path, but the build-utils

```suggestion
  # ';./lib/?.lua;./lib/?/init.lua' to package.path, but the build-utils
```
fixes editorconfig check
