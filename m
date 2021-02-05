From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Fri, 05 Feb 2021 08:34:46 +0000
Message-ID: <98214.c773881828@nixpkgs.nixlore.dev>
In-Reply-To: <98214@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#issuecomment-773881828
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare e.g. locally:

```
$ nix repl .
Welcome to Nix version 2.3.8. Type :? for help.

Loading '.'...
Added 13288 variables.

nix-repl> :b agdaPackages.standard-library.passthru.tests.agda-categories
builder for '/nix/store/3s95n2jfiknz0h22ha7pjaascar34wm6-agda-categories-0.1.4.drv' failed with exit code 1; last 7 log lines:
  unpacking sources
  unpacking source archive /nix/store/bgzixb5wbxbivc7aznhyjzb2pc66ysnf-source
  source root is source
  patching sources
  configuring
  no configure script, doing nothing
  building
[0 built (1 failed)]
error: build of '/nix/store/3s95n2jfiknz0h22ha7pjaascar34wm6-agda-categories-0.1.4.drv' failed

```
