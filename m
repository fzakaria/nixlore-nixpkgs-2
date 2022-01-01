From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: split outputs & remove static archive
Date: Sat, 01 Jan 2022 17:20:55 +0000
Message-ID: <152743.c1003588672@nixpkgs.nixlore.dev>
In-Reply-To: <152743@nixpkgs.nixlore.dev>
References: <152743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152743#issuecomment-1003588672
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly cherry-picked, on macos 10.15:

```
...
patching script interpreter paths in /nix/store/mw3gv2bzqg8r12czdcghqhis78dwqjpj-libfido2-1.9.0-dev
cycle detected in the references of '/nix/store/621gxa435ky2yh717925j52aszyknb4h-libfido2-1.9.0' from '/nix/store/7lk7mwf9dyyqgx6qjggxx0xmq55sg0hw-libfido2-1.9.0-lib'
error: build of '/nix/store/0p9c6lbhjb0vkr2daygpgrk34257cka7-libfido2-1.9.0.drv' failed
```
