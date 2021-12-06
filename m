From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to install on fresh build on nixos 21.05 and on nixos unstable
Date: Mon, 06 Dec 2021 15:32:55 +0000
Message-ID: <147075.c986887558@nixpkgs.nixlore.dev>
In-Reply-To: <147075@nixpkgs.nixlore.dev>
References: <147075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147075#issuecomment-986887558
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To follow up on this, during backups I ran into some I/O issues.  I swapped out the SSD (before the bare metal install), and I just tried to perform a VM install again and it works now.

When I reinstalled proxmox, I used the latest version, so it's also possible that there was a proxmox issue, but in either case, I am now able to install steam in a VM.  Thanks for all of the help!
