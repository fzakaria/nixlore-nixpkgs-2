From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engauge-digitizer: init at 12.1
Date: Thu, 08 Jul 2021 22:37:49 +0000
Message-ID: <129664.rc666560411@nixpkgs.nixlore.dev>
In-Reply-To: <129664.patch.5c4d869adaa6@nixpkgs.nixlore.dev>
References: <129664@nixpkgs.nixlore.dev> <129664.patch.5c4d869adaa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129664#discussion_r666560411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/engauge-digitizer/default.nix b/pkgs/applications/science/math/engauge-digitizer/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    fftw
> +  ];
> +
> +  qmakeFlags = [ "CONFIG+=jpeg2000" "CONFIG+=pdf" "CONFIG+=log4cpp_null" ];
> +
> +  POPPLER_INCLUDE = "${libsForQt5.poppler.dev}/include/poppler/qt5";
> +
> +  POPPLER_LIB = "${libsForQt5.poppler}/lib";

```suggestion
  POPPLER_INCLUDE = "${poppler.dev}/include/poppler/qt5";

  POPPLER_LIB = "${poppler}/lib";
```
