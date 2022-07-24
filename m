From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] appleseed: 2.0.5-beta -> 2.1.0-beta
Date: Sun, 24 Jul 2022 16:36:10 +0000
Message-ID: <182690.rc928283104@nixpkgs.nixlore.dev>
In-Reply-To: <182690.patch.1b1757b045b1@nixpkgs.nixlore.dev>
References: <182690@nixpkgs.nixlore.dev> <182690.patch.1b1757b045b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182690#discussion_r928283104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/appleseed/default.nix b/pkgs/tools/graphics/appleseed/default.nix
> @@ -39,46 +76,36 @@ in stdenv.mkDerivation rec {
> [...]
> +    wrapProgram $out/bin/appleseed.studio --set PYTHONHOME ${python2}
> +  '';
> +
>    meta = with lib; {
> -    description = "Open source, physically-based global illumination rendering engine";
> +    description = ''
> +      Open source, physically-based global illumination rendering engine
> +    '';

```suggestion
    description = "Open source, physically-based global illumination rendering engine";
```
