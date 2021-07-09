From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engauge-digitizer: init at 12.1
Date: Fri, 09 Jul 2021 10:16:32 +0000
Message-ID: <129664.rc666840829@nixpkgs.nixlore.dev>
In-Reply-To: <129664.patch.5c4d869adaa6@nixpkgs.nixlore.dev>
References: <129664@nixpkgs.nixlore.dev> <129664.patch.5c4d869adaa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129664#discussion_r666840829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/engauge-digitizer/default.nix b/pkgs/applications/science/math/engauge-digitizer/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    openjpeg
> +    openjpeg.dev
> +    log4cpp
> +    libjpeg
> +    fftw
> +  ];
> +
> +  qmakeFlags = [ "CONFIG+=jpeg2000" "CONFIG+=pdf" "CONFIG+=log4cpp_null" ];

```suggestion
  qmakeFlags = [
    "CONFIG+=jpeg2000"
    "CONFIG+=pdf"
    "CONFIG+=log4cpp_null"
  ];
```
