From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use `systemd-nspawn` as OCI backend
Date: Tue, 14 Jun 2022 04:32:33 +0000
Message-ID: <177602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177602
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-nspawn` makes light containers, and can [spawn these off OCI bundles](https://www.freedesktop.org/software/systemd/man/systemd-nspawn.html) as well. There are some corner case advantages like being able to do nested containerization with `systemd-nspawn` and even `docker` or `podman` as well. At the moment, [`virtualisation.oci-containers.backend`](https://search.nixos.org/options?channel=22.05&show=virtualisation.oci-containers.backend&from=0&size=50&sort=relevance&type=packages&query=oci) only supports `docker` and `podman` but it should be possible to add `nspawn` as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177602
