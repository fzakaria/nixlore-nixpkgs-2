From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Standardize CUDA arch's/compute capabilities
Date: Fri, 11 Mar 2022 20:34:53 +0000
Message-ID: <163700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163700
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Right now every package builds CUDA with their own notion of CUDA architectures. As @SomeoneSerge notes in https://github.com/numtide/nixpkgs-unfree/pull/8#discussion_r824044775,

> (e.g. `cudaArchList = [ "8.6+PTX" ];` in pytorch is `cudaCapabilities = [ "compute_86" ]` in jaxlib)

In order to provide a consistent experience we should probably standardize these possible options, much like how licenses and platforms are currently standardized into enum-ish concepts.

In the future perhaps we can add a nixpkgs-wide config option to set which CUDA arch you'd like things built against.

Opening this issue now to track the problem, and brainstorm possible solutions.

cc @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163700
