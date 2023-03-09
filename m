From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: magma: lexicographic sorting of CUDA capabilities is not future-proof
Date: Thu, 09 Mar 2023 14:26:41 +0000
Message-ID: <220343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220343
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Per https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1125236419, assuming NVIDIA continues with its current compute capability naming scheme, `magma` will run into issues with the launch of Blackwell.

### Additional context

This is a followup from https://github.com/NixOS/nixpkgs/pull/218265.

### Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220343
