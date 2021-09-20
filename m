From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: Kata Containers
Date: Mon, 20 Sep 2021 00:47:20 +0000
Message-ID: <138595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138595
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Kata Containers is a project of the [Open Infrastructure Foundation](https://openinfra.dev/projects/).  It aims to build a secure container runtime with lightweight virtual machines that feel and perform like containers, but provide stronger workload isolation using hardware virtualization technology as a second layer of defense.  

It incorporates the Intel Clear Containers project, supports a range of hardware including x86_64, AMD64, ARM, IBM p-series, and IBM z-series.  It supports multiple hypervisors including QEMU, Cloud-Hypervisor and Firecracker, and integrates with the containerd project among others.

It might be nice to have this as part of NixOS's [`virtualization`](https://search.nixos.org/options?channel=21.05&from=0&size=50&sort=relevance&type=options&query=virtualisation) options tree, eg `virtualisation.kata`.

**Metadata**

* homepage URL:  https://katacontainers.io/
* source URL:  https://github.com/kata-containers
* license:  Apache2
* platforms:  linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138595
