From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_leo2:_1.6.2_=E2=86=92_1.7.0?=
Date: Mon, 15 Nov 2021 10:32:02 +0000
Message-ID: <141612.rc749193203@nixpkgs.nixlore.dev>
In-Reply-To: <141612.patch.cafe9f88fc38@nixpkgs.nixlore.dev>
References: <141612@nixpkgs.nixlore.dev> <141612.patch.cafe9f88fc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141612#discussion_r749193203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/leo2/default.nix b/pkgs/applications/science/logic/leo2/default.nix
> @@ -1,20 +1,31 @@
> [...]
> +      url = "https://github.com/niklasso/minisat/commit/7eb6015313561a2586032574788fcb133eeaa19f.patch";
> +      stripLen = 1;
> +      extraPrefix = "lib/";
> +      sha256 = "sha256:01ln7hi6nvvkqkhn9hciqizizz5qspvqffgksvgmzn9x7kdd9pnh";
> +    })
> +  ];
> +
> +  preConfigure = ''

Patching should be done in postPatch.
