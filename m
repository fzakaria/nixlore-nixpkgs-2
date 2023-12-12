From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 12 Dec 2023 11:20:12 +0000
Message-ID: <167670.rc1423850515@nixpkgs.nixlore.dev>
In-Reply-To: <167670.rc1423846572@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.rc1423846572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1423850515
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
> @@ -0,0 +1,26 @@
> [...]
> +For hermeticity, Nix derivations do not allow any state to carry over between builds, making a transparent incremental build within a derivation impossible.
> +
> +However, we can tell Nix explicitly what the previous build state was, by representing that previous state as a derivation output. This allows the passed build state to be used for an incremental build.
> +
> +To build a derivation based on build checkpoints, the following steps needs to be fullfilled:
> +    * - run prepareCheckpointBuild on the desired derivation
> +    *   e.G `checkpointArtifacts = (pkgs.checkpointBuildTools.prepareCheckpointBuild pkgs.virtualbox);`
> +    * - change something you want in the sources of the package( e.G using source override)

Also the `*` and indentation below.

See "View file" in the GitHub UI for a usually ok preview, or https://github.com/NixOS/nixpkgs/blob/master/doc/README.md for the real thing.
