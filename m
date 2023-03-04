From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openjdk (staging-next, aarch64-linux)
Date: Sat, 04 Mar 2023 20:52:28 +0000
Message-ID: <219513.c1454871601@nixpkgs.nixlore.dev>
In-Reply-To: <219513@nixpkgs.nixlore.dev>
References: <219513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219513#issuecomment-1454871601
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to
```
87bfed87336d693fcf2de10c9a1861ea4d6ca6ae is the first bad commit
commit 87bfed87336d693fcf2de10c9a1861ea4d6ca6ae
Merge: 44fd51cd47a1 945ff62ef890
Author: Sergei Trofimovich <slyich@gmail.com>
Date:   Thu Mar 2 21:44:27 2023 +0000

    Merge pull request #218582 from trofi/gnumake-update
    
    gnumake: 4.4 -> 4.4.1

 pkgs/development/tools/build-managers/gnumake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
cc @trofi
