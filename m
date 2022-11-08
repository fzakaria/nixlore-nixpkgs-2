From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stunnel does not serve old archives on their website
Date: Tue, 08 Nov 2022 22:48:13 +0000
Message-ID: <200288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200288
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

older stunnel releases cannot be rebuilt, e.g. in 22.05 building stunnel tries to get the folllowing file:
https://www.stunnel.org/downloads/stunnel-5.63.tar.gz
but that fails on 404.

We need to either contact upstream to make them keep old archives, or switch to some stable urls (github snapshots? :/)

... and now I need to check why my system tries to rebuild stunnel, grmbl. But that's unrelated, nixpkgs should be rebuildable.

### Notify maintainers
@thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200288
