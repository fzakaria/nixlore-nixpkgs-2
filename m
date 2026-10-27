From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Tue, 27 Oct 2026 12:40:36 +0000
Message-ID: <575637.rc4388764413@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4388764413
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027124036.vCgzXh4gwUye9W0cdR3iWa4i8w2mSZSEqd6vW7--eAY@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://codeberg.org/lzj15/rill";
> +    changelog = "https://codeberg.org/lzj15/rill/src/branch/${finalAttrs.src.tag}/CHANGELOG.md";
> +    description = "Minimalist scrolling window manager for river";

```suggestion
    description = "Minimalist scrolling window manager for river";
    homepage = "https://codeberg.org/lzj15/rill";
    changelog = "https://codeberg.org/lzj15/rill/src/branch/${finalAttrs.src.rev}/CHANGELOG.md";
```
`src.rev` is more robust to overrides.
