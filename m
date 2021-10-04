From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containerd: 1.5.5 -> 1.5.7; containerd_1_4: 1.4.9 -> 1.4.11
Date: Mon, 04 Oct 2021 16:21:40 +0000
Message-ID: <140501.c933645127@nixpkgs.nixlore.dev>
In-Reply-To: <140501@nixpkgs.nixlore.dev>
References: <140501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140501#issuecomment-933645127
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140501` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  11 packages built:

- charliecloud
- containerd
- containerd_1_4
- docker
- docker-gc
- fn-cli
- grype
- ignite
- nvidia-docker
- out-of-tree
- pipework

---

repo2docker failures are unrelated (python dependencies).
