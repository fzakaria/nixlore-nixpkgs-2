From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.6p1 -> 1.9.7
Date: Sat, 15 May 2021 14:24:41 +0000
Message-ID: <123110.c841666752@nixpkgs.nixlore.dev>
In-Reply-To: <123110@nixpkgs.nixlore.dev>
References: <123110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123110#issuecomment-841666752
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123110` at c88cbfed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- mysql-workbench

  7 packages built successfully:

- charliecloud
- interlock
- lxqt.lxqt-sudo
- passExtensions.pass-tomb
- qsudo
- sudo
- tomb

--------

Result of `nixpkgs-review pr 123110` at c88cbfed run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- mysql-workbench

  7 packages built successfully:

- charliecloud
- interlock
- lxqt.lxqt-sudo
- passExtensions.pass-tomb
- qsudo
- sudo
- tomb

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`configureFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/security/sudo/default.nix:45:3:
```
   |
45 |   configureFlagsArray = [
   |   ^
```
