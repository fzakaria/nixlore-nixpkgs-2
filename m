From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/../rust.section.md: add section overview
Date: Mon, 22 Aug 2022 21:37:48 +0000
Message-ID: <187922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187922
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit adds a brief five-bullet outline for the manual's Rust section, which has grown extremely large.  It's easy for a reader to be overwhelmed by it, especially because the manual's HTML formatting doesn't include any kind of TOC outline below second-level headers.

The goal here is to get across to the user that:

- You can install rustc and cargo from nixpkgs
- Nixpkgs supports two approaches to packaging crates
- There are community-supported overlays outside of Nixpkgs

See also: #187919, #187921

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187922
base-commit: 3297274b6d6fd40df8b551a6c9f965b44560712b
