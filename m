From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Thu, 21 Jan 2021 15:18:38 +0000
Message-ID: <101852.rc561963141@nixpkgs.nixlore.dev>
In-Reply-To: <101852.patch.b248510454fb@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.patch.b248510454fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r561963141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wmderland/default.nix b/pkgs/applications/window-managers/wmderland/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  cmakeBuildType = "MinSizeRel";
> +
> +  patches = optional stdenv.isDarwin ./0001-remove-flto.patch;

I prefer it if we applied this patch everywhere to prevent bit rot.
