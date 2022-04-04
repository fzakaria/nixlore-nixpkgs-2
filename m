From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Mon, 04 Apr 2022 23:37:21 +0000
Message-ID: <167250.rc842219105@nixpkgs.nixlore.dev>
In-Reply-To: <167250.patch.565201d76962@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev> <167250.patch.565201d76962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#discussion_r842219105
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -2,6 +2,7 @@
>  , opencv3, gtest, blas, gomp, llvmPackages, perl
>  , cudaSupport ? config.cudaSupport or false, cudatoolkit, nvidia_x11

Hmm, maybe I should get rid of this `nvidia_x11` while I'm at it? But this would demand some testing
