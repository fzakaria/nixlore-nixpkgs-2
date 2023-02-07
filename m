From: "eddsteel" <eddsteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wavebox: 4.11.3->10.114.26-2
Date: Tue, 07 Feb 2023 18:38:04 +0000
Message-ID: <200938.rc1099056396@nixpkgs.nixlore.dev>
In-Reply-To: <200938.patch.115710e54d2a@nixpkgs.nixlore.dev>
References: <200938@nixpkgs.nixlore.dev> <200938.patch.115710e54d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200938#discussion_r1099056396
X-GitHub-Login: eddsteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,67 +1,86 @@
> [...]
> +    libdrm
> +    mesa
> +    gtk4
> +    qt5.qtbase
>    ];
>  
> -  runtimeDependencies = [ (lib.getLib udev) libnotify ];
> +  runtimeDependencies = [ (getLib udev) libnotify gtk4 ];

```suggestion
  runtimeDependencies = [ (lib.getLib udev) libnotify gtk4 ];
```
