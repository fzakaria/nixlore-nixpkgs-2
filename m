From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 19:22:44 +0000
Message-ID: <237648.rc1230068297@nixpkgs.nixlore.dev>
In-Reply-To: <237648.rc1229540949@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev> <237648.rc1229540949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#discussion_r1230068297
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -50,13 +53,17 @@ let
> [...]
>      bazelTestFlags = bazelTestFlags;
> +    bazelRunFlags = bazelRunFlags;
> +    runTargetFlags = runTargetFlags;
>      bazelFetchFlags = bazelFetchFlags;
> +    bazelTargets = bazelTargets;
>      bazelTestTargets = bazelTestTargets;
> +    bazelRunTarget = bazelRunTarget;
>      dontAddBazelOpts = dontAddBazelOpts;

in this case I was simply following the source as it's currently written, aiming to minimize git blame noise
