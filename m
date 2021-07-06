From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: handle new checksum types in initrd
Date: Tue, 06 Jul 2021 07:06:23 +0000
Message-ID: <126158.c874514772@nixpkgs.nixlore.dev>
In-Reply-To: <126158@nixpkgs.nixlore.dev>
References: <126158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126158#issuecomment-874514772
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. I haven't written a NixOS test yet but ones that test the initrd sound hard.

I could use the regular initrd tests as a reference but I don't really have the time right now.

This change is rather trivial though, we just need those modules to be available in the initrd and everything just works.  
I've tested booting an xxhash btrfs.
