From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_18: 2.18.0 -> 2.18.1
Date: Tue, 03 Oct 2023 17:46:05 +0000
Message-ID: <258839.c1745444198@nixpkgs.nixlore.dev>
In-Reply-To: <258839@nixpkgs.nixlore.dev>
References: <258839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258839#issuecomment-1745444198
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sudo systemctl stop nix-daemon.service
sudo ./result/bin/nix-daemon --daemon
./result/bin/nix build ".#bash" --rebuild --no-link
echo $?
0
```
