From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Grammatical Framework
Date: Fri, 09 Jun 2023 15:14:08 +0000
Message-ID: <236861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236861
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Grammatical Framework is a programming language for multilingual natural language applications.

The project contains:
- a compiler ([gf-core](https://github.com/GrammaticalFramework/gf-core))
- [runtimes](https://github.com/GrammaticalFramework/gf-core/tree/master/src/runtime) for 
  - C,
  - Haskell, 
  - Python 
  - and more
- a few libraries
  - the standard library (a.k.a. the [Resource Grammar Library](https://github.com/GrammaticalFramework/gf-rgl))
  - a [Wordnet library](https://github.com/GrammaticalFramework/gf-rgl) 
  - and some more

All of these would need to be packaged up separately. I currently have a [repository](https://github.com/anka-213/cclaw-nix-stuff/tree/nix-flakes) with a flake with packages for these, but I'm not sure how to structure it to make it follow the conventions of nixpkgs?

The RGL library updates pretty often and does not have any explicitly tagged releases, so I'm not sure how best to handle that in order to give users access to the latest version of that library? I'm also wondering how to handle the environment variables that are required in order for the compiler to detect the installed libraries?

Could someone give me a few pointers so I could send a proper pull request for these packages?

**Metadata**

* homepage URL: https://www.grammaticalframework.org/
* source URL: https://github.com/GrammaticalFramework/gf-core
* license: GPL for the compiler, LGPL for the runtimes and libraries
* platforms: linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236861
