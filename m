From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove issue #56943 workarounds
Date: Tue, 14 Feb 2023 16:10:51 +0000
Message-ID: <215715.rc1106039654@nixpkgs.nixlore.dev>
In-Reply-To: <215715.rc1103446559@nixpkgs.nixlore.dev>
References: <215715@nixpkgs.nixlore.dev> <215715.rc1103446559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215715#discussion_r1106039654
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -45,11 +45,6 @@ in
>      hash = "sha256-KPQLgXSonuOgphagYN2JN+CMIpmjTIPUTCqOPDk0UYU=";
>    };
>  
> -  # Fixes error
> -  # Couldn’t recognize the image file format for file "*.svg"

before
```
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/mihzapwslgszs2amsvkywb7qnhnxb5zm-gdk-pixbuf-2.42.10/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
```

after
```
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/1pkbzqhij5ay6yd7q1vj5qk4rxyi4rkc-librsvg-2.55.1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
```
