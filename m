From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix spice-gtk dependency
Date: Tue, 03 May 2022 02:31:24 +0000
Message-ID: <171311.c1115555607@nixpkgs.nixlore.dev>
In-Reply-To: <171311@nixpkgs.nixlore.dev>
References: <171311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171311#issuecomment-1115555607
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, at first run from the result directory, I am getting the following error: 

```
Quickemu 3.15 using /nix/store/gj7hrpm1kbxdn2hyh2ivhv6h6l6mayv7-qemu-7.0.0/bin/qemu-system-x86_64 v7.0.0
 - Host:     "NixOS 22.05 (Quokka)" running Linux 5.17 (localhost.localdomain)
 - CPU:      11th Gen Intel(R) Core(TM) i7-1165G7 @ 2.80GHz
 - CPU VM:   1 Socket(s), 2 Core(s), 2 Thread(s), 8G RAM
cp: cannot create regular file 'ubuntu-impish/OVMF_VARS.fd': No such file or directory
 - EFI:      ERROR! ubuntu-impish/OVMF_VARS.fd is not a regular file or not writeable.
             Deleting ubuntu-impish/OVMF_VARS.fd. Please re-run quickemu.

```

Which I do not get on the version I have installed (I get a different error, fun). 

I am not sure what the issue here is, everything looks normal, and it very well could be the way I am using Quicmeu. I will try again tomorrow. Either way, thank you for the PR!
