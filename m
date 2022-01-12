From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manpages: empty $out/bin
Date: Wed, 12 Jan 2022 13:30:39 +0000
Message-ID: <154761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154761
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A manpages
/nix/store/l74pj6cxz94yc1lmwkm4c36nkpw6yj0b-man-pages-5.13
$ ls ./result/
bin
share
$ ls -a ./result/bin/
.
..
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154761
