From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable EFI initrd loader
Date: Sat, 16 Oct 2021 02:04:54 +0000
Message-ID: <140587.c944838697@nixpkgs.nixlore.dev>
In-Reply-To: <140587@nixpkgs.nixlore.dev>
References: <140587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140587#issuecomment-944838697
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's not a gray area, I was merely confused as to why it took *so long* until users hit the issue. I verified that indeed since 5.11 it *is* disabled in our config.

Note that **I** care about UEFI systems, but have used only GRUB since `systemd-boot` wouldn't install on ARM under U-Boot. Not sure if anything changed still.
