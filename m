From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokosscreenNG: Init at 3.0.5
Date: Thu, 03 Sep 2020 08:38:01 +0000
Message-ID: <96297.rc482806945@nixpkgs.nixlore.dev>
In-Reply-To: <96297.patch.656584ac362e@nixpkgs.nixlore.dev>
References: <96297@nixpkgs.nixlore.dev> <96297.patch.656584ac362e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96297#discussion_r482806945
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      sha256 = "1iibimv8xfxxfk44kkbrkay37ibdndjvs9g53mxr8x8vrsp917bz";
> +    })
> +  ];
> +
> +  qmakeFlags = [ "src/vokoscreenNG.pro" ];
> +
> +  nativeBuildInputs = [ qttools pkg-config qmake ];
> +  buildInputs = [

Trailing space making CI cry.
