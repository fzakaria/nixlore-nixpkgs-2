From: "mar-jac" <mar-jac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: tmpreaper
Date: Sat, 11 Mar 2023 17:21:54 +0000
Message-ID: <220699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220699
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

This package provides a program that can be used to clean out temporary-file directories. It recursively searches the directory, refusing to chdir() across symlinks, and removes files that haven't been accessed in a user-specified amount of time. You can specify a set of files to protect from deletion with a shell pattern. It will not remove files owned by the process EUID that have the `w' bit clear, unless you ask it to, much like `rm -f'. `tmpreaper' will not remove symlinks, sockets, fifos, or special files unless given a command line option enabling it to.



**Metadata**

* homepage URL: https://formulae.brew.sh/formula/tmpreaper
* source URL: https://packages.debian.org/sid/tmpreaper
* license: GPL-2.0-only
* platforms: linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220699
