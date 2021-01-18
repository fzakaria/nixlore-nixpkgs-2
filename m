From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20200225.2 -> 20200923.2
Date: Mon, 18 Jan 2021 01:01:43 +0000
Message-ID: <107846.c761918045@nixpkgs.nixlore.dev>
In-Reply-To: <107846@nixpkgs.nixlore.dev>
References: <107846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107846#issuecomment-761918045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107846` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- python37Packages.mask-rcnn
- python38Packages.mask-rcnn
- python39Packages.tensorflow-build_2
- python39Packages.tensorflow_2
- sysdig

  2 packages failed to build and already failed to build on hydra master:

- bear: log https://termbin.com/d3j4v <https://termbin.com/d3j4v>
- qv2ray: log https://termbin.com/i0rk <https://termbin.com/i0rk>

  4 packages failed to build and are new build failures:

- python37Packages.tensorflow_2: log was empty
- (python37Packages.tensorflow-build_2): log was empty
- python38Packages.tensorflow_2: log was empty
- (python38Packages.tensorflow-build_2): log was empty

2 packages built:

- abseil-cpp
- grpc
