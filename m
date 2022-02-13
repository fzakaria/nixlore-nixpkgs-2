From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-rounded-corners: init at 2021-11-06
Date: Sun, 13 Feb 2022 23:29:30 +0000
Message-ID: <150947.rc805432262@nixpkgs.nixlore.dev>
In-Reply-To: <150947.patch.90b0e30b3a9a@nixpkgs.nixlore.dev>
References: <150947@nixpkgs.nixlore.dev> <150947.patch.90b0e30b3a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150947#discussion_r805432262
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/3rdparty/kwin/kde-rounded-corners.nix b/pkgs/desktops/plasma-5/3rdparty/kwin/kde-rounded-corners.nix
> @@ -0,0 +1,49 @@
> [...]
> +      libepoxy
> +    ];
> +
> +    meta = with lib; {
> +      description = "Kwin effect making have rounded corners";
> +      homepage = "https://github.com/matinlotfali/KDE-Rounded-Corners";
> +      license = licenses.gpl3;
> +      maintainers = [ maintainers.marius851000 ];

```suggestion
      maintainers = with maintainers; [ marius851000 ];
```
