From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 15:15:11 +0000
Message-ID: <216245.rc2686865555@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686865555
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +        p.elevate
> +        p.face-recognition
> +        p.keyboard
> +        p.opencv4Full
> +        p.pycairo
> +        p.pygobject3
> +      ];
> +      makeWrapperArgs = [ "--set OMP_NUM_THREADS 1" ];

Let's be consistent with the plural & array v.s singular.

```suggestion
      makeWrapperArgs = [ "--set" "OMP_NUM_THREADS" "1" ];
```
