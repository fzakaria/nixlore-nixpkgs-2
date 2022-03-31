From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: nats-streaming-server-0.22.1: 1 advisory [6.5]
Date: Thu, 31 Mar 2022 20:01:47 +0000
Message-ID: <166677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166677
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=nats-streaming-server&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nats-streaming-server+in%3Apath&type=Code)

* [ ] [CVE-2022-26652](https://nvd.nist.gov/vuln/detail/CVE-2022-26652) CVSSv3=6.5 (nixos-21.11)

## CVE details

### CVE-2022-26652

NATS nats-server before 2.7.4 allows Directory Traversal (with write access) via an element in a ZIP archive for JetStream streams. nats-streaming-server before 0.24.3 is also affected.

-----
Scanned versions: nixos-21.11: efea022d6fe.

Cc @swdunlop

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166677
