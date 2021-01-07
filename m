From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nufraw: init at 0.43-3
Date: Thu, 07 Jan 2021 00:39:57 +0000
Message-ID: <108626.rc553044250@nixpkgs.nixlore.dev>
In-Reply-To: <108626.patch.e02bf0737b38@nixpkgs.nixlore.dev>
References: <108626@nixpkgs.nixlore.dev> <108626.patch.e02bf0737b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108626#discussion_r553044250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nufraw/default.nix b/pkgs/applications/graphics/nufraw/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    substituteAll ${./nufraw.thumbnailer} $out/share/thumbnailers/${pname}.thumbnailer
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://nufraw.sourceforge.io/";
> +
> +    description = "Utility to read and manipulate raw images from digital cameras";
> +

```suggestion
    description = "Utility to read and manipulate raw images from digital cameras";
```
