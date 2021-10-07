From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Kata Containers
Date: Thu, 07 Oct 2021 18:52:44 +0000
Message-ID: <138595.c938065231@nixpkgs.nixlore.dev>
In-Reply-To: <138595@nixpkgs.nixlore.dev>
References: <138595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138595#issuecomment-938065231
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

possible alternatives:

* [ignite](https://github.com/weaveworks/ignite) ([nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/ignite/default.nix)) based on [firecracker](https://github.com/firecracker-microvm/firecracker) ([nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/firecracker/default.nix))

related:

* kata-containers version 2 in [Mic92/doctor-cluster-config#0c40be8](https://github.com/Mic92/doctor-cluster-config/blob/0c40be8dd86282122f8f04df738c409ef5e3da1c/modules/k3s/kata-containers.nix)
   * via https://discourse.nixos.org/t/firecracker-or-kata-on-nixos/11169/12
   * removed in [4fda448](https://github.com/Mic92/doctor-cluster-config/commit/4fda4484582c54048d26d6fb239d30e63c0ff297) on 2021-09-01
     * @Mic92 why? easier to use firecracker directly?
* kata-containers version 1 in https://github.com/NixOS/nixpkgs/pull/93526
* firecracker in https://github.com/astro/microvm.nix via https://discourse.nixos.org/t/firecracker-or-kata-on-nixos/11169
