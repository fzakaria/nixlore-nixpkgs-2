From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: hred
Date: Fri, 25 Mar 2022 01:42:08 +0000
Message-ID: <165720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165720
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
I've been searching for a tool to extract structured data usefully from web pages which don't provide a machine-readable interface such as RSS, and I recently found `hred`. `hred` extracts data from html using a language based on css selectors, but unlike other programs such as `pup` that do the same, it outputs its matches in (fairly configurable) json rather than as a flat list, and if that's not configurable enough, it can easily be piped into `jq` for more complex processing. It also apparently handles xml.

It seems better-thought-out than other tools in the category to me, and it doesn't seem to die horribly when exposed to real-world html either, like xml-oriented things often do.

I did try running `node2nix` in a local checkout, and the derivation it produced worked for me with no tweaking, so this is probably fairly trivial to package. I'm just not really familiar with how nixpkgs handles node stuff, so I'm not confident doing it myself.

**Metadata**

* homepage URL: https://github.com/danburzo/hred
* source URL: https://github.com/danburzo/hred
* license: mit
* platforms: anywhere node.js works

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165720
