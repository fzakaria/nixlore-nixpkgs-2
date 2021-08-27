From: "N0lim" <N0lim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liberation circuit do not save progress of passing levels
Date: Fri, 27 Aug 2021 18:03:24 +0000
Message-ID: <135942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135942
X-GitHub-Login: N0lim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Failed to save mission status to [msn.dat]: couldn't open file.
If you are playing in a write-protected directory, you can specify a path for the
mission status file by editing init.txt."

I tried to change file
```console
sudo nano /nix/store/i62akcl7sm6q9swfc8za0idx5r5jhl1h-liberation-circuit-1.3/opt/liberation-circuit/init.txt
```
```nano
...
savefile /home/n0lim/liberation-circuit-files/saves/msn.dat
...
```
But get error 
` [ Ошибка записи /nix/store/i62akcl7sm6q9swfc8za0idx5r5jhl1h-liberation-circuit-1.3/opt/liberation-circuit/init.txt: Read-only file system ]`

I tried to change access rights and got error too
```console
[n0lim@nixos-PC:~]$ sudo mount /nix/store/i62akcl7sm6q9swfc8za0idx5r5jhl1h-liberation-circuit-1.3/opt/liberation-circuit/init.txt /mnt/
mount: /mnt: wrong fs type, bad option, bad superblock on /dev/loop0, missing codepage or helper program, or other error.
```
@angustrau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135942
