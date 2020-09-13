From: "jfaure" <jfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: J addons
Date: Sun, 13 Sep 2020 23:32:30 +0000
Message-ID: <97940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97940
X-GitHub-Login: jfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix expression for the J interpreter is here:
https://github.com/NixOS/nixpkgs-channels/blob/nixos-unstable/pkgs/development/interpreters/j/default.nix#L69

Addons are intended to be installed by running eg. `install 'plot'` as root in the jconsole interpreter

some J documentation:
https://code.jsoftware.com/wiki/Addons/Installation

---

edit: copied from #148465

> **Project description** `J` is a programming language, and its package manager sucks. But it has a few libraries that are hard to install otherwise (because `J` fetches them in the derivation directory), so it would be cool if its libraries were packaged directly under NixOS. Specifically, if the package could be overridden to specify which libraries to install.
> 
> This does not seem complicated since most libraries are very simply structured (most of the time two files, a manifest and the source file), and J is interprated so no building required (even though some libraries are bindings to other libraries, such as ncurses, and thus require the original library to be installed).
> 
> **Metadata**
> 
> * homepage URL: [overview of J libraries](https://code.jsoftware.com/wiki/Vocabulary/Libraries)
> * source URL: [the repo](http://www.jsoftware.com/jal/j902/addons/)
> * license: gpl3 or a commercial license from Jsoftware
> * platforms: linux, darwin, android

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97940
