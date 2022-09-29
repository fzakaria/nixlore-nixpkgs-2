From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbpf: add libbpf_1 for libbpf 1.0.1
Date: Thu, 29 Sep 2022 22:10:53 +0000
Message-ID: <193591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193591
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libbpf 1.x breaks too many packages to do a hard transition: just keep both packages for a while longer.

See https://github.com/libbpf/libbpf/issues/590 for discussion with upstream

###### Description of changes

This is a try-over from #187978 : since we can't upgrade to libbpf 1.0 in a go, give it a try with a subpackage.

Are there problems other than systemd (PR in progress, taking time) and pahole (upgrade available which requires libbpf1, just splitting PRs)? I see @vcunat fixed knot already.
If not I'm tempted to make this default to libbpf 1.x right away, but it doesn't really matter imo.

cc @saschagrunert

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193591
base-commit: a5b65f81919de8becebb2c5797c54b80d9f0afbe
