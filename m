From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sun, 13 Nov 2022 22:27:09 +0000
Message-ID: <201081.rc1020974366@nixpkgs.nixlore.dev>
In-Reply-To: <201081.patch.ccd434854d60@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.patch.ccd434854d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1020974366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    xorg.libXi
> +    e2fsprogs
> +    libGL
> +    libglvnd
> +    systemd
> +  ];
> +
> +  src = fetchFromGitLab {

src is normally put between version and nativeBuildInputs
