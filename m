From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openstack-metadata-fetcher: add support for IPv6
Date: Fri, 10 Mar 2023 17:17:08 +0000
Message-ID: <220510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220510
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At the moment, [`nixos/modules/virtualisation/openstack-metadata-fetcher.nix`](https://github.com/NixOS/nixpkgs/blob/aec607305a135cf667ce377b9333a4fa408f74cf/nixos/modules/virtualisation/openstack-metadata-fetcher.nix) always goes to `169.254.169.254` to look for metadata. [Newer versions of OpenStack support fetching metadata from either `169.254.169.254` or `fe80::a9fe:a9fe`.](https://docs.openstack.org/nova/zed/user/metadata.html#the-metadata-service) It would be nice if the `openstack-metadata-fetcher` was able to use the IPv6 address when it’s available.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220510
