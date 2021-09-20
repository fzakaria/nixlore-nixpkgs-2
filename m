From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kaldi fails to build on master
Date: Mon, 20 Sep 2021 12:30:17 +0000
Message-ID: <138597.c922884727@nixpkgs.nixlore.dev>
In-Reply-To: <138597@nixpkgs.nixlore.dev>
References: <138597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138597#issuecomment-922884727
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to
```
3c7fbeaf4ab650eab91a3f8d14b0a71858c55900 is the first bad commit
commit 3c7fbeaf4ab650eab91a3f8d14b0a71858c55900
Author: Tobias Mayer <tobim@fastmail.fm>
Date:   Mon Aug 2 21:11:14 2021 +0200

    Revert "Revert "cmake: 3.19.7 -> 3.21.0""
    
    This reverts commit bd57a30d1ba907783e73fe1d887bf62b8a7c1760.

 .../cmake/application-services.patch               | 26 ++++++++++------------
 .../tools/build-managers/cmake/default.nix         |  5 ++---
 2 files changed, 14 insertions(+), 17 deletions(-)
```
