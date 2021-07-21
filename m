From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Wed, 21 Jul 2021 04:16:27 +0000
Message-ID: <126141.c883873888@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-883873888
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Work around is no good, I ran out of 'disk' space :-(
> 
> How much ram

```
# df -h
Filesystem      Size  Used Avail Use% Mounted on
devtmpfs        390M     0  390M   0% /dev
tmpfs           3.9G     0  3.9G   0% /dev/shm
tmpfs           2.0G  6.3M  1.9G   1% /run
tmpfs           3.9G  456K  3.8G   1% /run/wrappers
tmpfs           3.9G   85M  3.8G   3% /
/dev/root       2.4G  2.4G     0 100% /iso
/dev/loop0      2.3G  2.3G     0 100% /nix/.ro-store
tmpfs           3.9G  3.8G   43M  99% /nix/.rw-store
overlay         3.9G  3.8G   43M  99% /nix/store
tmpfs           779M  108K  779M   1% /run/user/1001
/dev/sdb2        32M   21M   12M  63% /run/media/nixos/VTOYEFI
/dev/sda1       403G  3.0G  393G   1% /mnt
/dev/sda3       510M  4.0K  510M   1% /mnt/boot
tmpfs           779M   20K  779M   1% /run/user/0
```
