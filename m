From: "koenw" <koenw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Fix error when building images with many layers
Date: Wed, 12 Oct 2022 21:50:13 +0000
Message-ID: <141050.rc993925892@nixpkgs.nixlore.dev>
In-Reply-To: <141050.rc725540154@nixpkgs.nixlore.dev>
References: <141050@nixpkgs.nixlore.dev> <141050.rc725540154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141050#discussion_r993925892
X-GitHub-Login: koenw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -883,7 +883,7 @@ rec {
>                  lib.head (lib.strings.splitString "-" (baseNameOf conf.outPath));
>              paths = buildPackages.referencesByPopularity overallClosure;
>              nativeBuildInputs = [ jq ];
> -          } ''

Done.
