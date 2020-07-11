From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch xml2 to debian repo
Date: Sat, 11 Jul 2020 05:06:22 +0000
Message-ID: <92909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92909
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tool [xml2](https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/tools/text/xml/xml2/default.nix) is currently fetched from, according to the package:

`url = "https://web.archive.org/web/20160427221603/http://download.ofb.net/gale/xml2-0.5.tar.gz"`

This does not feel like a great idea.

I suggest moving to the repo [here](https://github.com/clone/xml2), which seems to be identical anyway. This would both be good practice and make the tool itself updateable (I want to write it a man page eventually, once I reverse engineer it).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92909
