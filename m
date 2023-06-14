From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Wed, 14 Jun 2023 12:43:33 +0000
Message-ID: <227145.rc1229555505@nixpkgs.nixlore.dev>
In-Reply-To: <227145.patch.263a816ac719@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.patch.263a816ac719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1229555505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -50,13 +53,16 @@ let
> [...]
>      bazelBuildFlags = bazelBuildFlags;
>      bazelTestFlags = bazelTestFlags;
> +    bazelRunFlags = bazelRunFlags;
> +    runTargetFlags = runTargetFlags;
>      bazelFetchFlags = bazelFetchFlags;
>      bazelTestTargets = bazelTestTargets;
> +    bazelRunTarget = bazelRunTarget;
>      dontAddBazelOpts = dontAddBazelOpts;

```suggestion
    inherit bazelFlags bazelBuildFlags bazelTestFlags bazelRunFlags runTargetFlags bazelFetchFlags bazelTestTargets bazelRunTarget dontAddBazelOpts;
```
please also include name
