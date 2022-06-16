From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pngpaste: init at 0.2.3
Date: Thu, 16 Jun 2022 23:11:25 +0000
Message-ID: <161288.rc899633185@nixpkgs.nixlore.dev>
In-Reply-To: <161288.r1009834218@nixpkgs.nixlore.dev>
References: <161288@nixpkgs.nixlore.dev> <161288.r1009834218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161288#discussion_r899633185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngpaste/default.nix b/pkgs/tools/graphics/pngpaste/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      Supported input formats are PNG, PDF, GIF, TIF, JPEG.
> +      Supported output formats are PNG, GIF, JPEG, TIFF.  Output
> +      formats are determined by the provided filename extension,
> +      falling back to PNG.
> +    '';
> +    homepage = "https://github.com/jcsalterego/pngpaste";
> +    changelog =
> +      "https://github.com/jcsalterego/pngpaste/raw/${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/jcsalterego/pngpaste/raw/${version}/CHANGELOG.md";
```
