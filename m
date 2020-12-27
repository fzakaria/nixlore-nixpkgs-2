From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapyuhd: 0.3.6 -> 0.4.1
Date: Sun, 27 Dec 2020 02:05:53 +0000
Message-ID: <107687.rc549053570@nixpkgs.nixlore.dev>
In-Reply-To: <107687.patch.b3e155a11b56@nixpkgs.nixlore.dev>
References: <107687@nixpkgs.nixlore.dev> <107687.patch.b3e155a11b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107687#discussion_r549053570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soapyuhd/default.nix b/pkgs/applications/radio/soapyuhd/default.nix
> @@ -13,7 +13,7 @@ in stdenv.mkDerivation {
>      owner = "pothosware";
>      repo = "SoapyUHD";
>      rev = "soapy-uhd-${version}";
> -    sha256 = "11kp5iv21k8lqwjjydzqmcxdgpm6yicw6d3jhzvcvwcavd41crs7";
> +    sha256 = "14rk9ap9ayks2ma6mygca08yfds9bgfmip8cvwl87l06hwhnlwhj";
>    };
>  
>    nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
