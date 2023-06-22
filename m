From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrcpy: 2.0 -> 2.1
Date: Thu, 22 Jun 2023 21:38:36 +0000
Message-ID: <239217.rc1239054811@nixpkgs.nixlore.dev>
In-Reply-To: <239217.patch.65dc76518a84@nixpkgs.nixlore.dev>
References: <239217@nixpkgs.nixlore.dev> <239217.patch.65dc76518a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239217#discussion_r1239054811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -31,24 +31,15 @@ stdenv.mkDerivation rec {
> [...]
> -    (fetchpatch {
> -      name = "fix-macos-build-error.patch";
> -      url = "https://github.com/Genymobile/scrcpy/commit/6b769675fa68e60c9765022e43c4d7b1e329353a.patch";
> -      hash = "sha256-lQx01HI0nTWdZFusLIswZT2iOgkP84btqF6F58tGNko=";
> -    })
> -  ];
> -
>    # postPatch:

```suggestion
```
