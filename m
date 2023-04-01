From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: consider splitting libnvcuvid out from nvidia_driver
Date: Sat, 01 Apr 2023 23:55:34 +0000
Message-ID: <224294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224294
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Verify if nvcuvid is actually hardware-depended and needs to be deployed impurely, like `libcuda.so`
- [ ] If it's not, split it out into a separate output or derivation
- [ ] Make other libraries link to it directly through Runpath

Motivated by https://github.com/NixOS/nixpkgs/issues/218859

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224294
