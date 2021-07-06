From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Tue, 06 Jul 2021 22:05:12 +0000
Message-ID: <129387.rc664907001@nixpkgs.nixlore.dev>
In-Reply-To: <129387.rc664594120@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev> <129387.rc664594120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#discussion_r664907001
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    python3
> +    python38Packages.sphinx

Changed.
