From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable/unstable-small boot tests blocked due to alsa-firmware failing `nix verify`
Date: Sun, 01 Aug 2021 09:31:53 +0000
Message-ID: <132286.c890484827@nixpkgs.nixlore.dev>
In-Reply-To: <132286@nixpkgs.nixlore.dev>
References: <132286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132286#issuecomment-890484827
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that patch fixed the bug.  At least for me.

I assume it was elusive because sparsity of files isn't perfectly reproducible (especially when you have /nix/store on a different FS, or maybe the order of files mattered).
