From: "sj14" <sj14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IO Error (open failed path://.snapshots errno:2 (No such file or directory)).
Date: Sun, 21 Jan 2024 15:21:39 +0000
Message-ID: <213989.c1902669240@nixpkgs.nixlore.dev>
In-Reply-To: <213989@nixpkgs.nixlore.dev>
References: <213989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213989#issuecomment-1902669240
X-GitHub-Login: sj14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else finding this, the workaround is to create a subvolume of the given path manually:
```
sudo btrfs subvolume create /<PATH>/.snapshots
```
