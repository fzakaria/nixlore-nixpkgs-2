From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: init at 6.61.0
Date: Sun, 06 Aug 2023 07:47:10 +0000
Message-ID: <242065.rc1285169916@nixpkgs.nixlore.dev>
In-Reply-To: <242065@nixpkgs.nixlore.dev>
References: <242065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242065#discussion_r1285169916
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/alttab-macos/default.nix b/pkgs/tools/misc/alttab-macos/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "alttab-macos";
> +  version = "6.61.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/lwouis/alt-tab-macos/releases/download/v${finalAttrs.version}/AltTab-${finalAttrs.version}.zip";
> +    sha256 = "0r871qzkpi6rwk1531r7maxagq8ikg8dv7flpidfx6ljaxhrxfbj";

```suggestion
    hash = "sha256-crmeYVeSmu5avNSd3dCbEeGnuqonh1HC5NnEOz8OB2U=";
```
