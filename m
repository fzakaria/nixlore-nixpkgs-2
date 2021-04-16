From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packaging request: dnsname
Date: Fri, 16 Apr 2021 11:36:39 +0000
Message-ID: <119607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119607
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
dnsname is a CNI plugin that adds dns resolution to podman container networks with dnsmasq. By default containers on a podman network will be able to reach each other via `containername.dns.podman`.

This package will need be listed along with `cni-plugins` in `virtualisation.containers.containersConf.settings .network.cni_plugin_dirs`. Since this plugin is podman-only I'm not sure if it needs be added everywhere else `cni-plugins` is added. AppArmor compatibility might require [workarounds](https://wiki.archlinux.org/index.php/Podman#Error_when_creating_a_container_with_bridge_network_in_rootless_mode).

**Metadata**

* homepage URL: https://github.com/containers/dnsname
* source URL: https://github.com/containers/dnsname
* license: Apache-2.0
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119607
