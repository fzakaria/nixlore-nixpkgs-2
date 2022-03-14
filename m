From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocclr: 4.5.2 -> 5.0.2
Date: Mon, 14 Mar 2022 10:55:25 +0000
Message-ID: <164015.c1066640468@nixpkgs.nixlore.dev>
In-Reply-To: <164015@nixpkgs.nixlore.dev>
References: <164015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164015#issuecomment-1066640468
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke `rocm-opencl-runtime` as indicated. Three failed builds, one working build. Not sure why you would insist on merging it.
```
01e69e9113354820690ac02512ab693edd034edd is the first bad commit
commit 01e69e9113354820690ac02512ab693edd034edd
Author: R. Ryantm <ryantm-bot@ryantm.com>
Date:   Sun Mar 13 16:01:08 2022 +0000

    rocclr: 4.5.2 -> 5.0.2

 pkgs/development/libraries/rocclr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 ```
Apparently all other rocm components need to be kept in sync.
