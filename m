From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagej: 150 -> 153
Date: Sun, 27 Jun 2021 16:14:58 +0000
Message-ID: <128077.rc659344114@nixpkgs.nixlore.dev>
In-Reply-To: <128077.patch.796ae067c4b6@nixpkgs.nixlore.dev>
References: <128077@nixpkgs.nixlore.dev> <128077.patch.796ae067c4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128077#discussion_r659344114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
> @@ -1,48 +1,68 @@
> [...]
> -    version = "150";
> +  desktopItem = makeDesktopItem {
> +    name = "ImageJ";
> +    desktopName = "ImageJ";
> +    icon = "imagej";
> +    categories = "Science;Utility;Graphics;";
> +    exec = "imagej";
> +  };

```suggestion
```
