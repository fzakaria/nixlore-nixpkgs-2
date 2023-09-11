From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.same_cdi: init at unstable-2023-02-28
Date: Mon, 11 Sep 2023 05:02:22 +0000
Message-ID: <253150.rc1320996277@nixpkgs.nixlore.dev>
In-Reply-To: <253150.patch.2d23d629d3c0@nixpkgs.nixlore.dev>
References: <253150@nixpkgs.nixlore.dev> <253150.patch.2d23d629d3c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253150#discussion_r1320996277
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
> @@ -842,6 +842,15 @@ in
>      };
>    };
>  
> +  same_cdi = mkLibretroCore {
> +    core = "same_cdi";
> +    extraBuildInputs = [ alsa-lib libGLU libGL portaudio python3 xorg.libX11 ];

From the log it looks like python3 should be in `extraNativeBuildInputs`
