From: "Aakodal" <Aakodal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Translation missing from certain Cinnamon components
Date: Fri, 30 Apr 2021 18:58:58 +0000
Message-ID: <121307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121307
X-GitHub-Login: Aakodal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Cinnamon modules are not translated, examples are:

- [ ] Menu editor
- [x] Settings - display
- [ ] Probably more according to https://github.com/NixOS/nixpkgs/issues/121307#issuecomment-987016106

---

> Edit - @bobby285271: The original issue is a packaging request for mintlocale but the discussion part is mostly about cinnamon localization so I am converting this issue to serve that purpose. Note that this package [requires `apt` package manager](https://github.com/linuxmint/mintlocale/blob/1e6a977165068d11b1c208bccaeb2bd9bcf98412/usr/lib/linuxmint/mintlocale/im.py#L41) and cannot really do what it should here. Here is the original issue:

**Project description**
mintlocale is Cinnamon's language helper. It allows users to change their DE's language. Currently, Cinnamon is only available in english under NixOS.

**Metadata**

* homepage URL: https://github.com/linuxmint/mintlocale
* source URL: https://github.com/linuxmint/mintlocale
* license: GPL-2.0
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121307
