From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openboardview: init at 9.0.3
Date: Sat, 25 Jun 2022 21:14:59 +0000
Message-ID: <179082.rc906724856@nixpkgs.nixlore.dev>
In-Reply-To: <179082.patch.0570ae054a7b@nixpkgs.nixlore.dev>
References: <179082@nixpkgs.nixlore.dev> <179082.patch.0570ae054a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179082#discussion_r906724856
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openboardview/default.nix b/pkgs/applications/science/electronics/openboardview/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "sha256-0vxWFNM9KQ5zs+VDDV3mVMfHZau4pgNxQ1HhH2vktCM=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config python3 ];
> +  buildInputs = [
> +    SDL2 fontconfig gtk3
> +  ];

```suggestion
  buildInputs = [ SDL2 fontconfig gtk3 ];
```
