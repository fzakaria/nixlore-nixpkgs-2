From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache not built with mod_md
Date: Thu, 16 Feb 2023 15:57:38 +0000
Message-ID: <216657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216657
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a Debian server I recently used [`mod_md`](https://httpd.apache.org/docs/trunk/mod/mod_md.html) for a very neat and hassle-less way to get SSL certs going. But it seems the apache in nixpkgs does not ship it by default.

@phryneas describes how to rebuild httpd to get it in <https://phryneas.de/mod_md-nixos>. But it would be nice to have it available without having to build Apache.

I’m opening this issue also as reference for others searching for "mod_md in nixos".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216657
