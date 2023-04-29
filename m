From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FileNotFoundError: [Errno 2] No such file or directory: '/boot/efi/nixos'
Date: Sat, 29 Apr 2023 20:59:41 +0000
Message-ID: <222116.c1528870705@nixpkgs.nixlore.dev>
In-Reply-To: <222116@nixpkgs.nixlore.dev>
References: <222116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222116#issuecomment-1528870705
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the kernel documentation on vfat, iocharset=utf8 is not recommended.
 > iocharset=utf8 is not recommended. If unsure, you should consider the utf8 option instead.
 
 using the uft8 option instead does not cause this issue: 
 `sudo mount -o utf8 /dev/sdaX /boot `

https://www.kernel.org/doc/html/latest/filesystems/vfat.html
