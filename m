From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xorg: improve splicing situtation
Date: Mon, 07 Nov 2022 05:58:55 +0000
Message-ID: <199912.c1305123200@nixpkgs.nixlore.dev>
In-Reply-To: <199912@nixpkgs.nixlore.dev>
References: <199912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199912#issuecomment-1305123200
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'll move
```
fca2b164c69 xorg.imake: fix cross
17d49dceda6 xorg.xdm: fix cross
```

to a separate PR so this can go in to master


`nix flake check` passes so i think this is ready to be merged
