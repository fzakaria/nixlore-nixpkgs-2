From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub-install: locale directory doesn't exist
Date: Thu, 17 Jun 2021 05:56:09 +0000
Message-ID: <125491.c862948745@nixpkgs.nixlore.dev>
In-Reply-To: <125491@nixpkgs.nixlore.dev>
References: <125491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125491#issuecomment-862948745
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if my case is related, but I had the same error after `sudo nixos-rebuild --upgrade boot`:
```
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/sda...
Installing for i386-pc platform.
/nix/store/18n04zvcv8zgysjbh2km6waxy77l2kx0-grub-2.06-rc1/sbin/grub-install: warning: cannot open directory `/nix/store/18n04zvcv8zgysjbh2km6waxy77l2kx0-grub-2.06-rc1/share/locale': No such file or directory.
Installation finished. No error reported.
```
The overall install didn't error. Attempting to reboot, it would be unable to boot:
`error: symbol grub_calloc not found. Entering resque mode...`
