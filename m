From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xpaste: init at 1.5
Date: Mon, 21 Nov 2022 20:20:20 +0000
Message-ID: <201602.rc1028481943@nixpkgs.nixlore.dev>
In-Reply-To: <201602.patch.d7251c9d296d@nixpkgs.nixlore.dev>
References: <201602@nixpkgs.nixlore.dev> <201602.patch.d7251c9d296d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201602#discussion_r1028481943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xpaste/default.nix b/pkgs/tools/text/xpaste/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  patches = [
> +  (fetchpatch {
> +    # https://github.com/ossobv/xpaste/pull/6
> +    name = "fix-function-call-after-wayland-update.patch";
> +    url = "https://github.com/ossobv/xpaste/commit/47412738dad4b5fc8bc287ead23c8440bfdc547d.patch";
> +    hash = "sha256-t4LZG600AsFTtKjXCxioGcAP4YcHIdQ/fVMIYjsunuA=";
> +  })
> +];

```suggestion
    (fetchpatch {
      # https://github.com/ossobv/xpaste/pull/6
      name = "fix-function-call-after-wayland-update.patch";
      url = "https://github.com/ossobv/xpaste/commit/47412738dad4b5fc8bc287ead23c8440bfdc547d.patch";
      hash = "sha256-t4LZG600AsFTtKjXCxioGcAP4YcHIdQ/fVMIYjsunuA=";
    })
  ];
```
