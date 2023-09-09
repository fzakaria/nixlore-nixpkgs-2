From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vipsdisp: 2.5.1 -> 2.6.0
Date: Sat, 09 Sep 2023 18:06:57 +0000
Message-ID: <254255.rc1320620550@nixpkgs.nixlore.dev>
In-Reply-To: <254255.patch.f9dc9b17a404@nixpkgs.nixlore.dev>
References: <254255@nixpkgs.nixlore.dev> <254255.patch.f9dc9b17a404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254255#discussion_r1320620550
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vipsdisp/default.nix b/pkgs/applications/graphics/vipsdisp/default.nix
> @@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/jcupitt/vipsdisp";
>      description = "Tiny image viewer with libvips";
>      license = licenses.mit;
> +    mainProgram = "vipsdisp";
>      maintainers = with maintainers; [ foo-dogsquared ];

```suggestion
    maintainers = with maintainers; [ foo-dogsquared ];
    platforms = platforms.unix;
```
