From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Mon, 19 Dec 2022 14:54:02 +0000
Message-ID: <167670.rc1052300482@nixpkgs.nixlore.dev>
In-Reply-To: <167670.r1223029387@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.r1223029387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1052300482
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/incremental-build.section.md b/doc/builders/special/incremental-build.section.md
> @@ -0,0 +1,20 @@
> +# pkgs.buildIncremental.*  {#sec-incremental-build}
> +
> +`pkgs.buildIncremental` provides a way to build derivations incrementally. It consists of two functions to make incremental builds using nix possible.
> +**Attention** Incrementality can't be added in a transparent manner, so incrementality is added within the derivation paradigm. Nix is not able to manage the state, but the underlying build tool can delegate the state management to recursive nix.
> +
> +## Building a project incrementally

This documentation needs to be clearer about how it can be used. It should come with an example showing users how it can be set up for a specific nixpkgs package, with code and commands that can be run and showing how much faster the build becomes.
