From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUDA-Team: improve runtime performance
Date: Wed, 17 May 2023 13:27:25 +0000
Message-ID: <232427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232427
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Improve runtime performance

This issue tracks the feature-level work done to improve the runtime performance of CUDA-accelerated packages in Nixpkgs.

- [ ] Patch package sources which hard-code supported CUDA versions or architectures to use Nixpkgs' configuration.
- [ ] Target user-requested CUDA architectures by leveraging `cudaCapabilities`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232427
