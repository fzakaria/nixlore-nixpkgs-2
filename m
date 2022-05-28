From: "Turakar" <Turakar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oci-containers does not support labels
Date: Sat, 28 May 2022 13:58:57 +0000
Message-ID: <175132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175132
X-GitHub-Login: Turakar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `virtualisation.oci-containers` configuration options do not support the assignment of labels. Labels are common for dynamic configuration, e.g. for [traefik](https://traefik.io).

### Steps to reproduce

Look at the [search tool](https://search.nixos.org/options?channel=21.11&show=virtualisation.oci-containers.containers.%3Cname%3E.workdir&from=0&size=50&sort=relevance&type=packages&query=oci-containers).

## Technical details

Channel 21.11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175132
