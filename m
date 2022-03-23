From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-03-23
Date: Wed, 23 Mar 2022 17:29:32 +0000
Message-ID: <165406.c1076609867@nixpkgs.nixlore.dev>
In-Reply-To: <165406@nixpkgs.nixlore.dev>
References: <165406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165406#issuecomment-1076609867
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct.
```
848091a52b734f2fb30c0e185befc31a2f3733de is the first bad commit
commit 848091a52b734f2fb30c0e185befc31a2f3733de
Merge: ab0e692ac7d d6525567585
Author: Vladimír Čunát <v@cunat.cz>
Date:   Wed Mar 23 08:32:39 2022 +0100

    Merge #160259: separateDebugInfo: Use --strip-unneeded
    
    ...into staging

 .../setup-hooks/separate-debug-info.sh             |  2 +-
 pkgs/development/libraries/libpsl/default.nix      |  2 ++
 .../analysis/valgrind/debug-info-from-env.patch    | 31 ++++++++++++++++++++++
 .../tools/analysis/valgrind/default.nix            |  6 +++++
 4 files changed, 40 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/analysis/valgrind/debug-info-from-env.patch
bisect found first bad commit%    
```
