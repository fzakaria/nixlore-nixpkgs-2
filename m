From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimx: init at 8.0
Date: Sun, 31 Jan 2021 13:58:28 +0000
Message-ID: <111416.rc567430538@nixpkgs.nixlore.dev>
In-Reply-To: <111416.patch.9fcc211220ec@nixpkgs.nixlore.dev>
References: <111416@nixpkgs.nixlore.dev> <111416.patch.9fcc211220ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111416#discussion_r567430538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    repo = "GIMX-configurations";
> +    rev = "f31bba7d3be57519540be290cd69ba6a8dc4e4d4";
> +    sha256 = "0wpxx2qxyiiblz2qrl5swg00ls1aq7i5vzlk0qlnqdq8ss8jssax";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ curl libusb1 bluez libxml2 ncurses5 libmhash
> +                  xorg.libX11 xorg.libXi xorg.libXext ];

```suggestion
  buildInputs = [
    curl libusb1 bluez libxml2 ncurses5 libmhash
    xorg.libX11 xorg.libXi xorg.libXext
  ];
```
