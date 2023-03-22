From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Wed, 22 Mar 2023 21:04:20 +0000
Message-ID: <203415.c1480257392@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#issuecomment-1480257392
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thanks for the reminder! I made some improvements a while ago to bundle necessary tools, make the boot script more portable, and pass SSH keys through the kernel command line rather than having to copy the whole initrd. I'll try to rebase and push within the next few days and hopefully that will resolve the current issues people have pointed out. Of course I'll still need someone to merge :)
