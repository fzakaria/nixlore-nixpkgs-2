From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python311Packages.torchaudio: 2.0.1 -> 2.0.2
Date: Sat, 13 May 2023 14:23:26 +0000
Message-ID: <231680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231680
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python311Packages.torchaudio: 2.0.1 -> 2.0.2
    
Release: https://github.com/pytorch/audio/releases/tag/v2.0.2
    
* By default inherits "config.cudaSupport" configuration.
* Fixes build error for lack of cuda_cudart.

CC @NixOS/cuda-maintainers 

Depends on: #231669

Cherry-picks:
* 81cbc9f10699f2d083a22351d5222aeadf05ecb8

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231680
base-commit: 2b60f353f6a0c4a6b8ad3385ee96876add33ad8e
