From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: init at unstable-2021-04-25
Date: Tue, 27 Apr 2021 12:07:44 +0000
Message-ID: <120618.rc621144813@nixpkgs.nixlore.dev>
In-Reply-To: <120618.patch.1fd6bf6a01c9@nixpkgs.nixlore.dev>
References: <120618@nixpkgs.nixlore.dev> <120618.patch.1fd6bf6a01c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120618#discussion_r621144813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/punes/default.nix b/pkgs/misc/emulators/punes/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  buildInputs = [ ffmpeg qtbase qtsvg libGLU ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsaLib ]
> +    ++ lib.optionals stdenv.hostPlatform.isBSD [ sndio ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  enableParallelBuilding = true;
> +

```suggestion
```

set by cmake.
