From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error: ipfs repo needs migration
Date: Thu, 13 May 2021 13:06:36 +0000
Message-ID: <113343.c840542244@nixpkgs.nixlore.dev>
In-Reply-To: <113343@nixpkgs.nixlore.dev>
References: <113343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113343#issuecomment-840542244
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used
```sh
nix shell nixpkgs#ipfs-migrator --command sudo -u ipfs IPFS_PATH=/path/to/ipfs/repo fs-repo-migrations
```
