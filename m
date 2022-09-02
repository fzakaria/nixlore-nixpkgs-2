From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd-nspawn: NixOS conf only allows to map a single port
Date: Fri, 02 Sep 2022 20:23:03 +0000
Message-ID: <189506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189506
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [systemd.nspawn.<name>.networkConfig](https://search.nixos.org/options?channel=22.05&show=systemd.nspawn.%3Cname%3E.networkConfig&from=0&size=50&sort=relevance&type=packages&query=systemd.nspawn), we can specify `Port`, but since it's a map/dictionary, we can only specify it once.

This means, we can only forward **one** port to the container.

And since, there are no things like `extraConfig`, there's really no way around this limitation.

@ck3d @ElvishJerricco @devplayer0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189506
