From: "ricochet" <ricochet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kube3d missing arm platforms
Date: Wed, 03 Nov 2021 01:50:14 +0000
Message-ID: <144326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144326
X-GitHub-Login: ricochet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
k3d creates containerized k3s clusters. This means, that you can spin up a multi-node k3s cluster on a single machine using docker.

This package already exists in nix but is missing arm and darwin platforms.

Rancher does support darwin and arm as a target: https://github.com/rancher/k3d/releases/tag/v5.0.3

- k3d-darwin-amd64
- k3d-linux-arm64

https://github.com/NixOS/nixpkgs/blob/a0dbe47318bbab7559ffbfa7c4872a517833409f/pkgs/applications/networking/cluster/kube3d/default.nix

Missing:

- [ ] aarch64-linux
- [ ] x86_64-darwin
- [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144326
