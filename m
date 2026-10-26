From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Mon, 26 Oct 2026 21:53:23 +0000
Message-ID: <575637.rc4382943289@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4382943289
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026215323.FUTL-2bXq4mjbbJjHIDPiwTCr37cSOcRnzRRQICIpCY@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    homepage = "https://codeberg.org/lzj15/rill";
> +    changelog = "https://codeberg.org/lzj15/rill/src/branch/${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://codeberg.org/lzj15/rill/src/branch/${finalAttrs.src.tag}/CHANGELOG.md";
```
