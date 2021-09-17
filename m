From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-docs: improved the installation instructions of Pleroma
Date: Fri, 17 Sep 2021 13:39:07 +0000
Message-ID: <138281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138281
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase & Squash of 

- https://github.com/NixOS/nixpkgs/pull/134257

The origin branch of #134257 was @massimo-zaniboni's master branch. GitHub is preventing me to push the rebase + squash on Massimo's master branch, hence on the original PR.

This is ready to get merged, but I'd like at least a Nixpkgs maintainer validation on this PR before pushing that to master.

This won't break the manual:

```
 nix-build nixos/release.nix -A manual.x86_64-linux     ninjatrappeur@trantor
these 4 derivations will be built:
  /nix/store/0jsk0269p0n0k97103giky2dvphbnjwd-generated-docbook.drv
  /nix/store/9rhsw9390g3h1dg3ipv7fs1x3vagj4fc-nixos-manual-combined.drv
  /nix/store/vdbh87xdmzn168farb6vyjm7rgfczyjp-manual-olinkdb.drv
  /nix/store/002fyz475hvl5j0j717mryfnqn90iqdb-nixos-manual-html.drv
these 4 paths will be fetched (1.85 MiB download, 29.54 MiB unpacked):
  /nix/store/27h02jx1dz10wfd4gbfqy4wdagxy0gdk-docbook-xsl-ns-1.79.2
  /nix/store/7w6wagy6d4a8xpc1a03c3rsdx8cm7fvn-documentation-highlighter
  /nix/store/b475xx4qnd89isp63zz1l6i6y49xqzg0-docbook5-5.0.1
  /nix/store/rqdvnpwgqzzrkfgak92ndidfi53jy6pz-options-docbook.xml
copying path '/nix/store/7w6wagy6d4a8xpc1a03c3rsdx8cm7fvn-documentation-highlighter' from 'https://cache.nixos.org'...
copying path '/nix/store/27h02jx1dz10wfd4gbfqy4wdagxy0gdk-docbook-xsl-ns-1.79.2' from 'https://cache.nixos.org'...
copying path '/nix/store/b475xx4qnd89isp63zz1l6i6y49xqzg0-docbook5-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rqdvnpwgqzzrkfgak92ndidfi53jy6pz-options-docbook.xml' from 'https://cache.nixos.org'...
building '/nix/store/0jsk0269p0n0k97103giky2dvphbnjwd-generated-docbook.drv'...
building '/nix/store/9rhsw9390g3h1dg3ipv7fs1x3vagj4fc-nixos-manual-combined.drv'...

manual-combined.xml validates

man-pages-combined.xml validates
building '/nix/store/vdbh87xdmzn168farb6vyjm7rgfczyjp-manual-olinkdb.drv'...
Writing /nix/store/liqiw9zm0j5mswbblw5y0f0myfw4l7mw-manual-olinkdb/manual.db for book(book-nixos-manual)
building '/nix/store/002fyz475hvl5j0j717mryfnqn90iqdb-nixos-manual-html.drv'...
Writing options.html for appendix(ch-options)
Writing release-notes.html for appendix(ch-release-notes)
Writing index.html for book(book-nixos-manual)
/nix/store/c2sa1awxvsgxvx2dds548a4fj65wvnrs-nixos-manual-html
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138281
base-commit: f8420fd6df9b70b10b88a66d4bfd085863e2f9d4
