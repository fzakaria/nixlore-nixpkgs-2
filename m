From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Thu, 03 Mar 2022 13:12:20 +0000
Message-ID: <157087.rc818641353@nixpkgs.nixlore.dev>
In-Reply-To: <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r818641353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdrmerge/default.nix b/pkgs/applications/graphics/hdrmerge/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  # dev dependencies
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    wrapQtAppsHook
> +  ];
> +
> +  # runtime dependencies

```suggestion
  nativeBuildInputs = [
    cmake
    pkg-config
    wrapQtAppsHook
  ];

```
Those comments are not accurate. nativeBuildInputs are things required in the arch that the build machine is on, buildInputs contains things in the arch that the final binary is in.
