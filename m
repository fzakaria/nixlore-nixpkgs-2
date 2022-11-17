From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] amazon-image: remove some legacy code, fetch ec2 metadata in stage-2
Date: Thu, 17 Nov 2022 21:01:45 +0000
Message-ID: <201676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201676
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This should make the initramfs in EC2 images smaller, and boot faster.

###### Things done

- [x] Booted `amazonImage.x86_64` on EC2 and checked that both the specified SSH key and the user data were used correctly
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201676
base-commit: 5931cbe8ae54ca2d4775d6e672144da776f8a4d3
