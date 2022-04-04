From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Mon, 04 Apr 2022 23:38:09 +0000
Message-ID: <167250.rc842219401@nixpkgs.nixlore.dev>
In-Reply-To: <167250.rc842219105@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev> <167250.rc842219105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#discussion_r842219401
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -2,6 +2,7 @@
>  , opencv3, gtest, blas, gomp, llvmPackages, perl
>  , cudaSupport ? config.cudaSupport or false, cudatoolkit, nvidia_x11

If you're up for it, but it's also prob not a blocker for this PR
