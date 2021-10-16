From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable EFI initrd loader
Date: Sat, 16 Oct 2021 02:02:59 +0000
Message-ID: <140587.c944838438@nixpkgs.nixlore.dev>
In-Reply-To: <140587@nixpkgs.nixlore.dev>
References: <140587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140587#issuecomment-944838438
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because few people use UEFI ARMv8 systems with NixOS, and among those people the knowledge of this magic kernel config option has been passed down as a valuable secret :-)

This isn't a "gray area" thing, our (default) systemd-boot boot path literally relies on this option, and it's only working on X86 because the kernel developer inexplicably made the default for this option dependent on the architecture (probably to not break backwards compatibility, and who cares about ARMv8 UEFI systems...).
