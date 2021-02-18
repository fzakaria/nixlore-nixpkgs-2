From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.arrayqueues: 1.2.0b0 -> 1.3.1
Date: Thu, 18 Feb 2021 00:19:56 +0000
Message-ID: <113533.c780941963@nixpkgs.nixlore.dev>
In-Reply-To: <113533@nixpkgs.nixlore.dev>
References: <113533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113533#issuecomment-780941963
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113533` at 81f3b062 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- python37Packages.arrayqueues <https://gist.github.com/1c00c17179335dc272f3ca13ff86a896>
- python37Packages.stytra <https://gist.github.com/017191feb28eae50e311b717888b803b>
- python38Packages.arrayqueues <https://gist.github.com/0aeda5b350ac5bccf3b6e37125812437>
- python38Packages.stytra <https://gist.github.com/d9cc15f3867ac3ff559032bcc06da186>
- python39Packages.arrayqueues <https://gist.github.com/dc6855c8ea7e79d10792a712f410c297>
- python39Packages.stytra <https://gist.github.com/2727bb683d629680c31988f5afe98462>

  1 suggestion:

- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/python-modules/arrayqueues/default.nix:1:8:
```
  |
1 | { lib, pkgs, buildPythonPackage, fetchPypi, isPy3k
  |        ^
```
