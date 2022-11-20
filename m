From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ansible 2.14 update
Date: Sun, 20 Nov 2022 12:04:34 +0000
Message-ID: <201699.c1321114576@nixpkgs.nixlore.dev>
In-Reply-To: <201699@nixpkgs.nixlore.dev>
References: <201699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201699#issuecomment-1321114576
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 201699` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python39Packages.pytest-ansible

  6 packages failed to build:

- ansible-later (python310Packages.ansible-later)
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python39Packages.ansible-kernel
- python39Packages.ansible-later
- python39Packages.ansible-runner

  11 packages built:

- ansible (ansible_2_14 ,python310Packages.ansible-core)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_12
- ansible_2_13
- kargo
- python310Packages.ansible
- python310Packages.ansible-compat
- python39Packages.ansible
- python39Packages.ansible-compat
- python39Packages.ansible-core
- python39Packages.ansible-lint
