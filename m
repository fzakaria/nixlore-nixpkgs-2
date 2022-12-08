From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Thu, 08 Dec 2022 15:00:20 +0000
Message-ID: <200977.rc1043452316@nixpkgs.nixlore.dev>
In-Reply-To: <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1043452316
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    cp -r --no-preserve=mod "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2/." "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2-readwrite"
> +    unlink "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2"
> +    mv "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2-readwrite" "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2"
> +    runHook postPatch
> +  '';
> +
> +  # As suggested in the nixpkgs manual section on building rust packages, the
> +  # derivation's Cargo.lock file is copied into the source.

```suggestion
```

Mentioning the manual is not needed.
