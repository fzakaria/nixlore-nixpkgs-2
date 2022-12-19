From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Mon, 19 Dec 2022 13:54:28 +0000
Message-ID: <167670.rc1052224072@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1052224072
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-incremental.nix b/pkgs/build-support/build-incremental.nix
> @@ -0,0 +1,54 @@
> [...]
> +  /* Prepare a derivation for local builds.
> +    *
> +    * This function prepares incremental builds by provinding,
> +    * containing the build output and the sources for cross checking.
> +    * The build output can be used later to allow incremental builds
> +    * by passing the derivation output to the `mkIncrementalBuild` function.
> +    *
> +    * To build a project incrementaly follow these steps:

Maybe this more concrete example should go into the manual?
