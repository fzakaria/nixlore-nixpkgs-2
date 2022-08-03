From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.10-nbclassic-0.4.3: npm unavailable
Date: Wed, 03 Aug 2022 15:43:40 +0000
Message-ID: <185028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185028
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
[1. build ](https://hydra.nixos.org/build/184847936#tabs-summary)

### Build log
https://hydra.nixos.org/build/184847936/nixlog/1

### Additional context
This is a dependency of jupyterlab which prevents me from using the latest jupyterlab in jupyterWith

I think this just needs `node` added somewhere but I'm not experienced enough with nixpkgs to inject it in the correct place.

### Notify maintainers
@elohmeier 

### Metadata
https://hydra.nixos.org/build/184847936#tabs-details

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185028
