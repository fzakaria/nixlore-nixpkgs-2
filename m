From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 15 Jun 2023 12:16:12 +0000
Message-ID: <227145.rc1230920686@nixpkgs.nixlore.dev>
In-Reply-To: <227145.rc1229555505@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.rc1229555505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1230920686
X-GitHub-Login: GaetanLepage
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

Done !
