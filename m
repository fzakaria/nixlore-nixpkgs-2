From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texworks: use Qt 5.15
Date: Wed, 03 Feb 2021 13:44:09 +0000
Message-ID: <111757.rc569422625@nixpkgs.nixlore.dev>
In-Reply-To: <111757.patch.b2e5c48ab3a8@nixpkgs.nixlore.dev>
References: <111757@nixpkgs.nixlore.dev> <111757.patch.b2e5c48ab3a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111757#discussion_r569422625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texworks/default.nix b/pkgs/applications/editors/texworks/default.nix
> @@ -14,6 +14,15 @@ mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      name = "fix-compilation-with-qt-5.15.patch";
> +      url = "https://github.com/TeXworks/texworks/commit/a5352a3a94e3685125650b65e6197de060326cc2.patch";
> +      sha256 = "0pf7h1m11x0s039bxknm7rxdp9b4g8ch86y38jlyy56c74mw97i6";
> +    })
> +  ];
> +
> +

```suggestion
  ];

```
