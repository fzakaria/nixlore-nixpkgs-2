From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.nccl: switch to autoAddOpenGLRunpathHook
Date: Thu, 09 Mar 2023 14:17:39 +0000
Message-ID: <220340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220340
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the enhancement

As proposed in https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1125238015, `nccl` should switch to `autoAddOpenGLRunpathHook` because invoking `addOpenGLRunpath` is manual and can easily cause breakages if files are missed.

### Additional context

This is a followup from https://github.com/NixOS/nixpkgs/pull/218265.

### Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220340
