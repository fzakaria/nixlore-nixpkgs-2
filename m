From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 17:11:56 +0000
Message-ID: <223664.rc1157543344@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1157498143@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1157498143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157543344
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix

Right, so the idea seems to be that we eventually want to construct our own `cudaStdenv`, such that when people use it they don't have to add `cuda_nvcc` to `nativeBuildInputs`, and that the desiredata about old-gcc new-libstdc++ is satisfied automatically. I intended this file as `cudaStdenv`'s future home
