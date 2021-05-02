From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "river: refactor"
Date: Sun, 02 May 2021 22:07:54 +0000
Message-ID: <121405.c830914527@nixpkgs.nixlore.dev>
In-Reply-To: <121405@nixpkgs.nixlore.dev>
References: <121405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121405#issuecomment-830914527
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> comparing derivations to completelly different PKGBUILDs....

"Completely different"? 

Nixpkgs is not an "esoteric" system like Windows or OS/2. It is a package manager that expects a typical GNU environment and executes Bash scripts to perform its tasks. Hey, you quoted KISS Linux!

Things that affect other package managers in general affect Nixpkgs in a similar manner: deprecation of unmaintained software, unstable upstream dependencies, patches &c. Indeed, you can look at the source code of many derivations and notice that they use patches from [Arch](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/misc/qlandkartegt/default.nix#L15), [Debian](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/games/rrootage/default.nix#L21), and even [Gentoo](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/development/libraries/xbase/default.nix#L14). Such things would be impossible in "completely different" environments. 

You assertion of "completely different" is unwarranted at least.
