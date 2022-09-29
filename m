From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape-extensions.living_hinge: init at unstable-2020-01-21
Date: Thu, 29 Sep 2022 07:30:10 +0000
Message-ID: <193431.rc983163536@nixpkgs.nixlore.dev>
In-Reply-To: <193431.patch.04836fa52f85@nixpkgs.nixlore.dev>
References: <193431@nixpkgs.nixlore.dev> <193431.patch.04836fa52f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193431#discussion_r983163536
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
> @@ -8,6 +8,38 @@
> [...]
> +      find "$out/share/inkscape/extensions/" -name "*.py" -exec chmod +x {} \;
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +      description = "This is an extension for creating living hinges in Inkscape.";
> +      homepage = "https://github.com/lifelike/hexmapextension";

```suggestion
      homepage = "https://github.com/stogo/Inkscape_LivingHinge"
```
