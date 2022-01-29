From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] various packages: disable broken parallel builds
Date: Sat, 29 Jan 2022 10:50:23 +0000
Message-ID: <157264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157264
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Part of #142338

###### Things done
- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of ~all~ most (only the first iteration) packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

nixpkgs-review:
```
1 package marked as broken and skipped:
mht2htm

16 packages built:
alliance ats-acc ats2 cqrlog cudatext cudatext-gtk ddrescueview goverlay hylafaxplus ipvsadm lazarus lazarus-qt lazpaint munin netboot transgui
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157264
base-commit: ea1446f5566f65146b2794d494e8bfe5a4ca1291
