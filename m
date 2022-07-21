From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipqr: init at 1.0.0
Date: Thu, 21 Jul 2022 22:15:47 +0000
Message-ID: <182222.rc927143666@nixpkgs.nixlore.dev>
In-Reply-To: <182222.patch.4f010615bd29@nixpkgs.nixlore.dev>
References: <182222@nixpkgs.nixlore.dev> <182222.patch.4f010615bd29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182222#discussion_r927143666
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipqr/default.nix b/pkgs/applications/misc/clipqr/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    desktopName = "ClipQR";
> +    exec = "clipqr";
> +    categories = [ "Utility" ];
> +    icon = "clipqr";
> +    comment = "Scan QR codes on screen and from camera";
> +    genericName = "ClipQR";
> +    })
> +  ];

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "ClipQR";
      desktopName = "ClipQR";
      exec = "clipqr";
      categories = [ "Utility" ];
      icon = "clipqr";
      comment = "Scan QR codes on screen and from camera";
      genericName = "ClipQR";
    })
  ];
```
