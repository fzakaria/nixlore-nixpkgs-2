From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infer: Static Analysis suite by Facebook
Date: Tue, 30 Nov 2021 19:07:52 +0000
Message-ID: <148048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148048
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
> Infer is a static analysis tool - if you give Infer some Java or C/C++/Objective-C code it produces a list of potential bugs. Anyone can use Infer to intercept critical bugs before they have shipped to users, and help prevent crashes or poor performance.

Infer is a static analyzer for Java, C, C++, and Objective-C (written in OCaml). My main reason for wanting this in nixpkgs is to use it for analyzing C programs within nixpkgs. In particular, I want to use it for https://github.com/NixOS/nixpkgs/pull/124556 - since this will reduce the chance of security issues in the nixpkgs core. You can see a usage example in the comments of https://github.com/NixOS/nixpkgs/pull/124556.

**Metadata**

* homepage URL: https://fbinfer.com/
* source URL: https://github.com/facebook/infer
* license: mit
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148048
