From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: init at 0.8.0
Date: Sun, 17 Dec 2023 14:18:43 +0000
Message-ID: <253056.rc1429173537@nixpkgs.nixlore.dev>
In-Reply-To: <253056.patch.be85c7707669@nixpkgs.nixlore.dev>
References: <253056@nixpkgs.nixlore.dev> <253056.patch.be85c7707669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253056#discussion_r1429173537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plugdata/default.nix b/pkgs/applications/audio/plugdata/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    xorg.libX11
> +    xorg.libXrandr
> +    xorg.libXinerama
> +    xorg.libXext
> +    xorg.libXcursor
> +    xorg.libXrender
> +  ])}";
> +  dontPatchELF = true; # needed or nix will try to optimize the binary by removing "useless" rpath

And that breaks it?
