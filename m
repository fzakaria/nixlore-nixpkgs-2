From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Mon, 19 Jun 2023 16:47:48 +0000
Message-ID: <238622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238622
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updated the default cudaPackages from 11.7 to 11.8 to address https://github.com/NixOS/nixpkgs/issues/222778. Pytorch doesn't support 12, yet, so this is an interim change. A nixpkgs-review with cudaSupport enabled is forthcoming.

Replaces 224927.

@ConnorBaker, @samuela, @SomeoneSerge - ugh, sorry about 224927. I think I managed to salvage the changes here.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238622
base-commit: 97f556cac1530ab7fd1dc75c4066fc9405f00cce
