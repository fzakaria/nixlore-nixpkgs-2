From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: condition python2 behind new withPython argument
Date: Wed, 30 Nov 2022 01:32:53 +0000
Message-ID: <203395.rc1035443702@nixpkgs.nixlore.dev>
In-Reply-To: <203395.patch.d3b71d535cb6@nixpkgs.nixlore.dev>
References: <203395@nixpkgs.nixlore.dev> <203395.patch.d3b71d535cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203395#discussion_r1035443702
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -116,9 +117,6 @@ in stdenv.mkDerivation rec {
>      shared-mime-info
>      libwebp
>      libheif
> -    python
> -    # Duplicated here because python.withPackages does not expose the dev output with pkg-config files

Can we keep this comment?
