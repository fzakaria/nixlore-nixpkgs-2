From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_binutils:_2.35.1_=E2=86=92_2.35.2?=
Date: Mon, 18 Oct 2021 06:45:38 +0000
Message-ID: <142012.c945414125@nixpkgs.nixlore.dev>
In-Reply-To: <142012@nixpkgs.nixlore.dev>
References: <142012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142012#issuecomment-945414125
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's safe enough to merge without trying first in a separate Hydra jobset.  I think we encountered problems even in some minor binutils bump.  Perhaps we could risk it and roll back in case of problems.

[The docs](https://github.com/NixOS/rfcs/blob/master/rfcs/0085-nixos-release-stablization.md#definitions) says: "Patching is preferred over updates." but I haven't looked into this specific case, in particular whether good patches are available for our current version.
