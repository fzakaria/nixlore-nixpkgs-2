From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 20 Dec 2022 12:54:12 +0000
Message-ID: <167670.rc1053284042@nixpkgs.nixlore.dev>
In-Reply-To: <167670.rc1052224072@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.rc1052224072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1053284042
X-GitHub-Login: messemar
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

I have integrated it into the manual.
