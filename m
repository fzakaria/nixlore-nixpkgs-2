From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Mon, 20 Sep 2021 09:14:27 +0000
Message-ID: <138479.rc711998129@nixpkgs.nixlore.dev>
In-Reply-To: <138479.patch.71666e18f1af@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev> <138479.patch.71666e18f1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#discussion_r711998129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -12,23 +12,15 @@
> [...]
> -    (fetchpatch { # https://github.com/OSGeo/PROJ/issues/2557
> -      name = "gie_self_tests-fail.diff"; # included in >= 8.0.1
> -      url = "https://github.com/OSGeo/PROJ/commit/6f1a3c4648bf06862dca0b3725cbb3b7ee0284e3.diff";
> -      sha256 = "0gapny0a9c3r0x9szjgn86sspjrrf4vwbija77b17w6ci5cq4pdf";
> -    })
> -  ];
> -
>    postPatch = lib.optionalString (version == "7.2.1") ''

This should be removed.
