From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Wed, 28 Oct 2026 07:12:27 +0000
Message-ID: <575637.rc4397845356@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4397845356
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028071227.UB8R-ViDirkXKN0hHL9Uf0qarmt0L3YyB03jitYPoBY@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Minimalist scrolling window manager for river";
> +    homepage = "https://codeberg.org/lzj15/rill";
> +    changelog = "https://codeberg.org/lzj15/rill/src/branch/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://codeberg.org/lzj15/rill/src/branch/${finalAttrs.src.tag}/CHANGELOG.md";
```
