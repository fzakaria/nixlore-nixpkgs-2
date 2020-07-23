From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow fetchzip to use fetchurl's urls attribute
Date: Thu, 23 Jul 2020 05:39:53 +0000
Message-ID: <93690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93690
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

It appears that `fetchurl` has the ability to set multiple urls to be tried. If `fetchzip` is built on top of `fetchurl` it should be possible to have a list of mirror urls to try.

Especially when some upstream sources are broken and there's mirrors.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93690
