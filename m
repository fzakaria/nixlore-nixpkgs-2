From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error: ipfs repo needs migration
Date: Thu, 13 May 2021 13:02:29 +0000
Message-ID: <113343.c840539887@nixpkgs.nixlore.dev>
In-Reply-To: <113343@nixpkgs.nixlore.dev>
References: <113343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113343#issuecomment-840539887
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak 

``` fish
❯ nix run nixpkgs.ipfs-migrator -c sudo -u ipfs IPFS_PATH=/var/lib/ipfs/ fs-repo-migrations
error: unrecognised flag '-c'
Try 'nix --help' for more information.
```

What am I doing wrong?

EDIT: Also worked for me with

``` fish
nix-shell -p ipfs-migrator --run "IPFS_PATH=/var/lib/ipfs sudo -u ipfs fs-repo-migrations"
```
