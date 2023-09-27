From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: init at unstable-2023-09-23
Date: Wed, 27 Sep 2023 11:48:17 +0000
Message-ID: <257626.rc1338482712@nixpkgs.nixlore.dev>
In-Reply-To: <257626.patch.12c0339d9cc4@nixpkgs.nixlore.dev>
References: <257626@nixpkgs.nixlore.dev> <257626.patch.12c0339d9cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257626#discussion_r1338482712
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    rev = "21c38d9fd1d3d89376c870cec5c5e5dc7086bc3c";
> +    hash = "sha256-bZlMHlNKSydh9eGm5cFSEtv/RV9sA5ABs99uurblBZY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];

```suggestion
  ];

```
