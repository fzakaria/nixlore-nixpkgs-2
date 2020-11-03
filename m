From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlc: init at 3.9
Date: Tue, 03 Nov 2020 23:28:39 +0000
Message-ID: <102670.rc517015000@nixpkgs.nixlore.dev>
In-Reply-To: <102670.patch.f8e066b5ed09@nixpkgs.nixlore.dev>
References: <102670@nixpkgs.nixlore.dev> <102670.patch.f8e066b5ed09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102670#discussion_r517015000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/mlc/default.nix b/pkgs/tools/system/mlc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "1x7abm9hbv9hkqa3cgxz6l04m3ycyl40i4zgx1w819pc10n6dhdb";
> +  };
> +
> +  sourceRoot = "Linux";
> +
> +  nativeBuildInputs = [ patchelf ];
> +
> +  phases = [ "unpackPhase" "installPhase" "patchPhase" ];

Generally you shouldn't overwrite phases.
