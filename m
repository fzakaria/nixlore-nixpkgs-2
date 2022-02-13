From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.7.1 -> 9.13.0
Date: Sun, 13 Feb 2022 12:56:58 +0000
Message-ID: <159776.c1038095305@nixpkgs.nixlore.dev>
In-Reply-To: <159776@nixpkgs.nixlore.dev>
References: <159776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159776#issuecomment-1038095305
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failed to start for me.
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:r-ryantm/nixpkgs/auto-update/postman#postman
$ ./result/bin/postman                                                                         
./result/bin/postman: error while loading shared libraries: libxshmfence.so.1: cannot open shared object file: No such file or directory
```
