From: "sebastien" <sebastien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 8pk0rb4d3a09wb7klpdy9rdhrx0cx2lh-python3.10-awslambdaric-2.0.0.drv fails on x64
Date: Thu, 21 Jul 2022 03:12:21 +0000
Message-ID: <182298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182298
X-GitHub-Login: sebastien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce the behavior:

1. build python3.10-awslambdaric on Nix 26fe7618c7efbbfe28db9a52a21fb87e67ebaf06 (nixos-22.05-small 2022-07-21)

### Build log

https://gist.github.com/91de4b430eab437250046a037d86d2d9

### Additional context

One unit test is failing, maybe it's a pytest change?

### Notify maintainers

@zowoq 

### Metadata

Note that I'm running Nix through a build system that checks out a specific commit of Nix, and I'm not sure the output below matches what is actually used (ie, the channel and nixpkgs).

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.11-200.fc36.x86_64, Fedora Linux, 36 (Workstation Edition)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(spierre): `"nixpkgs-21.11pre310022.14b0f20fa1f, home-manager"`
 - nixpkgs: `/home/spierre/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182298
