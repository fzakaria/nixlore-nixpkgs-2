From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_crow-translate:_2.9.2_=E2=86=92_2.9.5?=
Date: Wed, 11 May 2022 10:01:55 +0000
Message-ID: <172410.rc870113585@nixpkgs.nixlore.dev>
In-Reply-To: <172410.patch.ced8e41eefd1@nixpkgs.nixlore.dev>
References: <172410@nixpkgs.nixlore.dev> <172410.patch.ced8e41eefd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172410#discussion_r870113585
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/crow-translate/default.nix b/pkgs/applications/misc/crow-translate/default.nix
> @@ -11,74 +11,28 @@
> [...]
> -    })
> -  ];
> -
> -  postPatch = ''
> -    cp -r ${circleflags}/flags/* data/icons
> -    cp -r ${fluent}/src/* data/icons
> -  '';
> +  patches = (substituteAll {

patches should be a list
