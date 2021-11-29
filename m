From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: webkitgtk-2.32.4: 1 advisory [5.3]
Date: Mon, 29 Nov 2021 17:39:42 +0000
Message-ID: <147911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147911
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=webkitgtk&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=webkitgtk+in%3Apath&type=Code)

* [ ] [CVE-2021-42762](https://nvd.nist.gov/vuln/detail/CVE-2021-42762) CVSSv3=5.3 (nixos-21.05)

## CVE details

### CVE-2021-42762

BubblewrapLauncher.cpp in WebKitGTK and WPE WebKit before 2.34.1 allows a limited sandbox bypass that allows a sandboxed process to trick host processes into thinking the sandboxed process is not confined by the sandbox, by abusing VFS syscalls that manipulate its filesystem namespace. The impact is limited to host services that create UNIX sockets that WebKit mounts inside its sandbox, and the sandboxed process remains otherwise confined. NOTE: this is similar to CVE-2021-41133.

-----
Scanned versions: nixos-21.05: 4f37689c8a2.

Cc @dasj19
Cc @hedning
Cc @maxeaubrey

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147911
