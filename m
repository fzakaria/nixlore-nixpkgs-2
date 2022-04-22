From: "volisoft" <volisoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Fri, 22 Apr 2022 20:13:10 +0000
Message-ID: <169693.c1106825232@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1106825232
X-GitHub-Login: volisoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boot has only permissions for root. Though, this doesn't explain why switch to new configuration fails, since I'm running the command as sudo. There's something with the upgrade of systemd to 250.4. 
```console
$ sudo ls -la /boot
total 32
drwx------  5 root root 16384 Jan  1  1970 .
drwxr-xr-x 20 root root  4096 Feb 15 23:13 ..
drwx------  2 root root  4096 Dec 16 22:40 cc111dcf9f9f45ef855a4a7cda35ac7a
drwx------  6 root root  4096 Dec 16 22:40 EFI
drwx------  3 root root  4096 Apr 22 02:24 loader
```
