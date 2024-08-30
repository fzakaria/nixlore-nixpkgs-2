From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Fri, 30 Aug 2024 20:39:28 +0000
Message-ID: <260754.c2322305219@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2322305219
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So is the wiki missing a step to enable DT mode here?

@tobiasBora This is covered in the wiki. To my knowledge, the steps in the [Alternative board-specific installation notes](https://wiki.nixos.org/wiki/NixOS_on_ARM/Raspberry_Pi_5#Alternative_board-specific_installation_notes) section are still accurate, though should likely be updated to refer to nixos-hardware instead of my flake.

The "Setting up a generic UEFI NixOS" section was not written by me, and does seem to contain some notable omissions. I think it should probably be unified with the latter section.
