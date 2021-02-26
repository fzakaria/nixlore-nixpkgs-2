From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diskcache: 5.1.0 -> 5.2.1, python3Packages.pandas: 1.2.2 -> 1.2.3
Date: Fri, 26 Feb 2021 16:32:45 +0000
Message-ID: <114473.c786753659@nixpkgs.nixlore.dev>
In-Reply-To: <114473@nixpkgs.nixlore.dev>
References: <114473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114473#issuecomment-786753659
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114473` at d46f0a54 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.slicedimage <https://gist.github.com/fbe5a1b6615a635957bfc6f7d228df6a>
- python38Packages.slicedimage <https://gist.github.com/a2dce53a8c51078f86349ac12e8cf52e>
- python39Packages.slicedimage <https://gist.github.com/6f2cb8a3b44d3240355a6f0909981e0f>

  3 packages built:

- python37Packages.diskcache <https://gist.github.com/e396f4c52f90aa9d1396d2fa84556b78>
- python38Packages.diskcache <https://gist.github.com/78ed967cd8f2d8c4667b82f4ae473318>
- python39Packages.diskcache <https://gist.github.com/b83391c2bd065d79a5f5f99670408d83>

  1 suggestion:

- warning: unused-argument

Unused argument: `django`.
Near pkgs/development/python-modules/diskcache/default.nix:10:3:
```
   |
10 | , django
   |   ^
```
--------

Result of `nixpkgs-review pr 114473` at d46f0a54 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.slicedimage <https://gist.github.com/768cd40e84af6ee5487fcab101ac7f9b>

  5 packages built:

- python37Packages.diskcache <https://gist.github.com/0b7934281775a3cf68200b3407c73470>
- python37Packages.slicedimage <https://gist.github.com/89be69861eae09ebbcb67a3bfd9079a4>
- python38Packages.diskcache <https://gist.github.com/8073662710cde01e98bb181c7f5bbd80>
- python38Packages.slicedimage <https://gist.github.com/bf6ccea11433bb4bc3d8df2f04691d2f>
- python39Packages.diskcache <https://gist.github.com/6c838fa1e03fda36a9da3051549b3f5b>

  1 suggestion:

- warning: unused-argument

Unused argument: `django`.
Near pkgs/development/python-modules/diskcache/default.nix:10:3:
```
   |
10 | , django
   |   ^
```
