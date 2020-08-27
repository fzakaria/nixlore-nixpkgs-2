From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokosscreenNG: Init at 3.0.5
Date: Thu, 27 Aug 2020 05:44:28 +0000
Message-ID: <96297.rc478147931@nixpkgs.nixlore.dev>
In-Reply-To: <96297.patch.656584ac362e@nixpkgs.nixlore.dev>
References: <96297@nixpkgs.nixlore.dev> <96297.patch.656584ac362e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96297#discussion_r478147931
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      url = "https://github.com/vkohaupt/vokoscreenNG/commit/0a3784095ecca582f7eb09551ceb34c309d83637.patch";
> +      sha256 = "1iibimv8xfxxfk44kkbrkay37ibdndjvs9g53mxr8x8vrsp917bz";
> +    })
> +  ];
> +
> +  qmakeFlags = [ "src/vokoscreenNG.pro" ];
> +
> +  nativeBuildInputs = [ qttools qtbase pkg-config qmake ];

qtbase is already in buildTools and it shouldn't be here.
