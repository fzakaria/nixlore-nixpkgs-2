From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: update OpenRA
Date: Sat, 29 Aug 2020 12:08:29 +0000
Message-ID: <96600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96600
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

OpenRA is already in nixpkgs, but the stable release is outdated by about a year (20200503 vs 20190314).
I tried to do the basic things myself (updating hashes, fixing up some stuff related to upstream changes), but I ran into a mono/msbuild wall where I don't understand what is going on. Also, I only looked into the engine part - maybe the mods also need updating?

@fusion809 @msteen @rardiol Would you be able to take a look at this?

Known required changes:
* 'default' make target is now 'all'
* The build now needs msbuild
* ???

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96600
