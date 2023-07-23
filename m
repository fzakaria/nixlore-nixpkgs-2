From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sun, 23 Jul 2023 16:07:04 +0000
Message-ID: <238392.rc1271474385@nixpkgs.nixlore.dev>
In-Reply-To: <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1271474385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37493,6 +37493,45 @@ with pkgs;
> [...]
> +    rev = "ee125707e2185d8bf3f35f8da67fafa893769c4f";
> +    sha256 = "sha256-w4Gg5kTB6yUj+BZxDMLMEksMBAdjQlywHuFAROdTZBo=";
> +  };
> +  xash3d-gearbox = callPackage ../games/xash3d/wrapper.nix {
> +    hlsdk = hlsdk-gearbox;
> +    name = "gearbox";
> +    dllname = "opfor";
> +  };

Please move these into games/xash3d/default.nix and use callPackages here
