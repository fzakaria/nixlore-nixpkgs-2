From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Thu, 11 Jan 2024 10:29:22 +0000
Message-ID: <260745.rc1448632310@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1448575764@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1448575764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1448632310
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

> If GPU support is provided via a package input argument, should it be enabled by default?

> By default, software packaged in source code form has CUDA support disabled, because of the unfree license. To solve this, you can enable builds with CUDA support with a nixpkgs wide configuration, or use binary packaged CUDA compatible software such as [blender-bin](https://github.com/edolstra/nix-warez/tree/master/blender).
> 
> From https://nixos.wiki/wiki/CUDA#Some_things_to_keep_in_mind_when_setting_up_CUDA_in_NixOS

Maybe we could require https://app.cachix.org/cache/cuda-maintainers to cache it instead of hydra.
