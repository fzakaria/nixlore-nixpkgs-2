From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Rustpad
Date: Sat, 05 Jun 2021 23:30:09 +0000
Message-ID: <125869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125869
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[Rustpad](https://github.com/ekzhang/rustpad) (live demo: https://rustpad.io) is an _efficient_ and _minimal_ open-source collaborative text editor based on the operational transformation algorithm. It lets users collaborate in real time while writing code in their browser. Rustpad is completely self-hosted and fits in a tiny Docker image, no database required.

**Metadata**

* homepage URL: https://rustpad.io
* source URL: https://github.com/ekzhang/rustpad
* license: mit
* platforms: unix (probably)

---

The [`Dockerfile`](https://github.com/ekzhang/rustpad/blob/f19d11f555bec51c55e5a5b139b9cee736728fab/Dockerfile) gives a first idea of what needs doing:

* `rustwasm`
* server
* some NPM/Typescript GUI

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125869
