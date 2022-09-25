From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.openscad: cannot export to PDF
Date: Sun, 25 Sep 2022 14:20:26 +0000
Message-ID: <192895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192895
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

OpenSCAD seems to be built without support for PDF exports.

(This is a very useful feature to print projections on paper to check the
dimensions of a design for example).

Version: OpenSCAD version 2021.01
On nixpkgs: master (2022-09-18)


## Steps to reproduce

- Open OpenSCAD
- Go to File -> Export -> Export as PDF…
- Save to some file
- Observe the following error in the OpenSCAD console:
  > ERROR: Export to PDF format was not enabled when building the application. 


---

CC package maintainers: @bjornfor @7c6f434c @gebner

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192895
