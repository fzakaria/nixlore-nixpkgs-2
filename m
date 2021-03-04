From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build on Darwin
Date: Thu, 04 Mar 2021 14:32:43 +0000
Message-ID: <115083.c790660246@nixpkgs.nixlore.dev>
In-Reply-To: <115083@nixpkgs.nixlore.dev>
References: <115083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115083#issuecomment-790660246
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115083` at 3d557461 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- charliecloud <https://gist.github.com/58dfb5013270f44c59060c51d57186f5>
- docker <https://gist.github.com/7a22731917562cac56c3e5f8312256fb> (docker-edge ,docker_20_10)
- docker-gc <https://gist.github.com/afcd5f5966ddc527c0c54f8c09438d68>
- grype <https://gist.github.com/2be0916feacda31049b57aa0b2b2ec19>
- out-of-tree <https://gist.github.com/e1cb8f0e158fd5ca66eaa51082a39d32>
- pipework <https://gist.github.com/2436c87cff2fb12b1c8c1aa92c570afe>
- python37Packages.jupyter-repo2docker <https://gist.github.com/1e993f32f244074b4dde440e62ff1646>
- python38Packages.jupyter-repo2docker <https://gist.github.com/03270baa371d00c441891bd2188f9b64>
- python39Packages.jupyter-repo2docker <https://gist.github.com/989c84310399090228ff609744040622>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/virtualization/docker/default.nix:13:34:
```
   |
13 |       , stdenv, fetchFromGitHub, fetchpatch, buildGoPackage
   |                                  ^
```
--------

Result of `nixpkgs-review pr 115083` at 3d557461 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- charliecloud <https://gist.github.com/202667efef1d911e26c5a4aea6e58e43>
- docker <https://gist.github.com/9185552b4b700ac76e36aa7caa945da5> (docker-edge ,docker_20_10)
- docker-gc <https://gist.github.com/fdce699dd797503fa38b472060489427>
- grype <https://gist.github.com/cf70ba84ba2ab0f9df7172a1865ab64e>
- nvidia-docker
- out-of-tree <https://gist.github.com/b0d2407b17ce83cc1d5ca05a70c362eb>
- pipework <https://gist.github.com/440aaf8a5396e7a438c98bbc4bf9ddda>
- python37Packages.jupyter-repo2docker <https://gist.github.com/bb7657fb19a283e1494d91f3704b767c>
- python38Packages.jupyter-repo2docker <https://gist.github.com/4e11633f51e298179f99de9bde2c3e8c>
- python39Packages.jupyter-repo2docker <https://gist.github.com/c5bb84181dda615e4411e44020f8da1b>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/virtualization/docker/default.nix:13:34:
```
   |
13 |       , stdenv, fetchFromGitHub, fetchpatch, buildGoPackage
   |                                  ^
```
