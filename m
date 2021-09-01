From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Wed, 01 Sep 2021 17:27:14 +0000
Message-ID: <136402.rc700420252@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#discussion_r700420252
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17766,6 +17766,7 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) OpenGL;
>      inherit (darwin.apple_sdk.libs) Xplugin;
>    };
> +  mesa-opencl = mesa.override { enableOpenCL = true; };

Considering there's already a `mesa_glu`, it should probably be named `mesa_opencl` for consistency.
