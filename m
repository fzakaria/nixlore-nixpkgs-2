From: "Nemo157" <Nemo157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cjdns: Not possible to bind on multiple interfaces
Date: Fri, 11 Sep 2020 11:08:45 +0000
Message-ID: <97759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97759
X-GitHub-Login: Nemo157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The [`cjdns.UDPInterface`](https://github.com/NixOS/nixpkgs/blob/a4ba0920891b8e5cd3ba923da508382f5b1b812d/nixos/modules/services/networking/cjdns.nix#L131) configuration only allows specifying a single interface on which to bind and connect to peers; this is then feed into [the array of interfaces](https://github.com/NixOS/nixpkgs/blob/a4ba0920891b8e5cd3ba923da508382f5b1b812d/nixos/modules/services/networking/cjdns.nix#L50) that the configuration supports. It should be possible to specify multiple UDP interfaces to bind on like the underlying config supports, e.g. for binding on both IPv6 and IPv4.

**Notify maintainers**
@ehmry

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97759
