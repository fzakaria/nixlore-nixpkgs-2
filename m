From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: 2.5.2 -> 2.6.0
Date: Wed, 21 Jun 2023 10:16:57 +0000
Message-ID: <238921.rc1236754102@nixpkgs.nixlore.dev>
In-Reply-To: <238921.patch.0e724ac89f3d@nixpkgs.nixlore.dev>
References: <238921@nixpkgs.nixlore.dev> <238921.patch.0e724ac89f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238921#discussion_r1236754102
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -26,28 +29,50 @@
> [...]
> +    '';
>      src = fetchFromGitHub {
>        owner = "prusa3d";
>        repo = "wxWidgets";
> -      rev = "489f6118256853cf5b299d595868641938566cdb";
> -      hash = "sha256-xGL5I2+bPjmZGSTYe1L7VAmvLHbwd934o/cxg9baEvQ=";
> +      rev = "78aa2dc0ea7ce99dc19adc1140f74c3e2e3f3a26";
> +      sha256 = "sha256-rYvmNmvv48JSKVT4ph9AS+JdstnLSRmcpWz1IdgBzQo=";

```suggestion
      hash = "sha256-rYvmNmvv48JSKVT4ph9AS+JdstnLSRmcpWz1IdgBzQo=";
```
