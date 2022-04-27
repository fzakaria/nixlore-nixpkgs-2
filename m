From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: pixel2svg at 0.3.0
Date: Wed, 27 Apr 2022 18:06:06 +0000
Message-ID: <170487.rc860107699@nixpkgs.nixlore.dev>
In-Reply-To: <170487.patch.6ec4d79ae246@nixpkgs.nixlore.dev>
References: <170487@nixpkgs.nixlore.dev> <170487.patch.6ec4d79ae246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170487#discussion_r860107699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pixel2svg/default.nix b/pkgs/tools/graphics/pixel2svg/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  propagatedBuildInputs = with python310Packages; [ pillow svgwrite ];
> +
> +  meta = with lib; {
> +    homepage = "https://florian-berger.de/en/software/pixel2svg/";
> +    description = "Converts pixel art to SVG - pixel by pixel";
> +    license = licenses.gpl3Plus;
> +    platform = platforms.all;

```suggestion
```
