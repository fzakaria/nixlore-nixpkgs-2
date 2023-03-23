From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_cadquery_2.0_=E2=86=92_2.2.0?=
Date: Thu, 23 Mar 2023 14:10:49 +0000
Message-ID: <222736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222736
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: `cadquery` (& `cq-editor`, the UI frontend)
- Latest released version: `2.2.0` (https://github.com/CadQuery/cadquery/releases/tag/2.2.0)

- Current version on the unstable channel: 2.0
- Current version on the stable/release channel: 2.0

(2.0 is from 2020)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@cotrouc @marcus7070

-----

Note for maintainers: Please tag this issue in your PR.

---

Notes:

* the current package is broken — I receive `error: cadquery-2.0 not supported for interpreter python3.10` when trying cadquery or `error: networkx-2.8.6 not supported for interpreter python3.7` when trying CQ-editor.
* seems quite tricky to package the new version — I have a failed attempt in #222734 which anyone is welcome to try and use.
* **There seems to be a flake available at https://github.com/marcus7070/cq-flake** — I haven't tried it yet though. Hopefully anyone interested in trying this package will benefit from this mention.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222736
