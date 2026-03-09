From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Mon, 09 Mar 2026 09:53:50 +0000
Message-ID: <259641.c4022531805@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-4022531805
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#473068](https://github.com/NixOS/nixpkgs/pull/473068) (polkit: 126 -> 127) removed the polkit agent SUID helper. cosmic-osd's authentication agent depends on the helper and does not yet have support for the IPC service, which breaks all applications that depend on polkit ([pop-os/cosmic-osd#169](https://github.com/pop-os/cosmic-osd/issues/169)). The cosmic team apparently targets polkit 124, so the incompatibility is not a priority for them.
> 
> See also [pop-os/cosmic-osd#170](https://github.com/pop-os/cosmic-osd/issues/170) for the same issue on Arch Linux. The Arch team's response was to add a patch to their polkit package that brings back the suid binary, though that feels like an unsatisfying solution.

This may also be the reason for https://github.com/pop-os/cosmic-epoch/issues/2618
