From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape-extensions.living_hinge: init at unstable-2020-01-21
Date: Mon, 18 Nov 2024 13:37:41 +0000
Message-ID: <193431.rc1846599969@nixpkgs.nixlore.dev>
In-Reply-To: <193431.patch.04836fa52f85@nixpkgs.nixlore.dev>
References: <193431@nixpkgs.nixlore.dev> <193431.patch.04836fa52f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193431#discussion_r1846599969
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
> @@ -8,6 +8,38 @@
> [...]
> +      cp -p *.inx *.py "$out/share/inkscape/extensions/"
> +      find "$out/share/inkscape/extensions/" -name "*.py" -exec chmod +x {} \;
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +      description = "This is an extension for creating living hinges in Inkscape.";

```suggestion
      description = "Extension for creating living hinges in Inkscape";
```
