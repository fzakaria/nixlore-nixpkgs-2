From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages.swc-core = @swc/core
Date: Wed, 12 Oct 2022 15:49:59 +0000
Message-ID: <195677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195677
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

swc is the "speedy web compiler"
fast alternative to tsc, to compile typescript to javascript without type-checking

swc is mentioned in a different context in #113294

`npm install @swc/core` adds 150 MByte to node_modules
so it makes sense to factor-out swc to a global package

example use: [vscode](https://github.com/microsoft/vscode) (#26698)
on a 2x2GHz machine, swc is 10x faster than tsc = 2 minutes vs 20 minutes

@swc/cli is a lightweight wrapper (1 MByte or so)
but has @swc/core as peer-dependency, so npm will install both

**Metadata**

* homepage URL: https://swc.rs/
* source URL: https://github.com/swc-project/swc
* license: apl2
* platforms: all

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195677
