From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Fri, 27 Jan 2023 15:26:35 +0000
Message-ID: <210477.rc1089090090@nixpkgs.nixlore.dev>
In-Reply-To: <210477.rc1088886891@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.rc1088886891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1089090090
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/dtkgui/default.nix b/pkgs/desktops/deepin/library/dtkgui/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    dtkcore
> +    librsvg
> +    qtimageformats
> +    freeimage
> +  ];

qtimageformats is a runtime dependency，is uesd for parse dci icons (webp format)
![image](https://user-images.githubusercontent.com/22803888/215120641-77705c42-a479-4329-9340-f8765689c151.png)
librsvg is  runtime dependency uesd by DSvgRenderer
freeimage is  runtime dependency uesd by  DImageHandler
