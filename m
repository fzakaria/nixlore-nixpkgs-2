From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: fix build
Date: Thu, 01 Oct 2020 19:37:19 +0000
Message-ID: <99312.c702354382@nixpkgs.nixlore.dev>
In-Reply-To: <99312@nixpkgs.nixlore.dev>
References: <99312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99312#issuecomment-702354382
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the same on debian with nix:
```
❯ nix-build ~/dev/os/nixpkgs -A tabnine
/nix/store/zv71q7nx41x7l83lc8vll4ga844vaa22-tabnine-3.1.1
❯ ls -l $(realpath ./result/bin/TabNine)
-r-xr-xr-x 1 wb wb 15837160 Jan  1  1970 /nix/store/0l29blcimkb75b87r1xqlri6sqba198p-TabNine
```
