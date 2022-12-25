From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "oneDNN: 2.7.1 -> 3.0", fixes #207551
Date: Sun, 25 Dec 2022 15:58:28 +0000
Message-ID: <207673.c1364702004@nixpkgs.nixlore.dev>
In-Reply-To: <207673@nixpkgs.nixlore.dev>
References: <207673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207673#issuecomment-1364702004
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura Seems to not work for me try to build `nix-shell -p onnxruntime`:
```
[ 72%] Building CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/subgraph_t5_encoder.cc.o
[ 72%] Building CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/unique.cc.o
[ 72%] Building CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/word_conv_embedding.cc.o
[ 73%] Linking CXX static library libonnxruntime_providers.a
[ 73%] Built target onnxruntime_providers
make: *** [Makefile:166: all] Error 2
error: builder for '/nix/store/ig9s93d3mfhmi4xhxyf12lg9ajxd5mdz-onnxruntime-1.12.1.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/p9b50f663r27s8p3ck65q4nrrwyrd3xj-obs-backgroundremoval-unstable-2022-05-02.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7vm7i0jjxkydwnl2wb1gr4iy2mklx7b5-wrapped-obs-studio-28.1.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jkhnbdf0gjzwfqqyr2qpc5w58sgcw7r4-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/94g8fhf3pz8jxc2ymvda7gdg3akj6flr-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9qafxa0kj44yxp297xzbywm1x9sdzih7-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jpw8y3iybwkfd9sshmchi190npzbla7n-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zlrdlx05mj12vkmk716pk23avrnqbv20-nixos-system-XXX-23.05pre-git.drv' failed to build
```
(seems equal to build logs above)
