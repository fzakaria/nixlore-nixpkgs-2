From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installation-cd: Build Graphical ISOs for aarch64
Date: Sun, 25 Sep 2022 12:29:46 +0000
Message-ID: <188619.c1257183710@nixpkgs.nixlore.dev>
In-Reply-To: <188619@nixpkgs.nixlore.dev>
References: <188619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188619#issuecomment-1257183710
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing an error when building the GNOME ISO.

```
$ nix-build nixos/release.nix -A iso_gnome --system aarch64-linux
[...]
error: a 'x86_64-linux' with features {} is required to build '/nix/store/7v9gqlcf6zn9al5b1gl8y4v8rrf2bx5k-loopback.cfg.drv', but I am a 'aarch64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```
