From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add meta.mainProgram to many packages
Date: Wed, 27 Apr 2022 14:36:31 +0000
Message-ID: <166865.c1111083006@nixpkgs.nixlore.dev>
In-Reply-To: <166865@nixpkgs.nixlore.dev>
References: <166865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166865#issuecomment-1111083006
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was incorrect for fulcio
```
λ git show HEAD
commit 24b407708661f6ffa2f1a19869caa7599096f7b3 (HEAD -> master, upstream/master, origin/master, origin/HEAD)
Merge: 941c24d3496 ad1f6eb1220
Author: Sandro <sandro.jaeckel@gmail.com>
Date:   Wed Apr 27 16:58:32 2022 +0200

    Merge pull request #170613 from NickCao/tun2socks

    tun2socks: init at 2.4.1

λ nix-build -A fulcio
this path will be fetched (4.27 MiB download, 16.08 MiB unpacked):
  /nix/store/18qlpw0vw3qf6mnvxlv0mhx7alqi0vw8-fulcio-0.3.0
copying path '/nix/store/18qlpw0vw3qf6mnvxlv0mhx7alqi0vw8-fulcio-0.3.0' from 'https://cache.nixos.org'...
/nix/store/18qlpw0vw3qf6mnvxlv0mhx7alqi0vw8-fulcio-0.3.0
λ ls ./result/bin
 fulcio
```
