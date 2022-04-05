From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Tue, 05 Apr 2022 13:10:24 +0000
Message-ID: <166909.rc842766652@nixpkgs.nixlore.dev>
In-Reply-To: <166909.patch.55a070a61664@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev> <166909.patch.55a070a61664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#discussion_r842766652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/wolfram/kernel.nix b/pkgs/applications/editors/jupyter-kernels/wolfram/kernel.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "19d9dvr0bv7iy0x8mk4f576ha7z7h7id39nyrggwf9cp7gymxf47";
> +  };
> +
> +  dontConfigure = true;
> +  dontInstall = true;
> +
> +  buildPhase = ''

```suggestion
  installPhase = ''
```
