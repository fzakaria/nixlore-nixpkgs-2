From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sat, 16 Oct 2021 21:38:16 +0000
Message-ID: <141913.c945010822@nixpkgs.nixlore.dev>
In-Reply-To: <141913@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#issuecomment-945010822
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the changes, it is possible to delete use-flatpak-from-path.patch and drop fetchpatch from arguments.

Done.

I also added the v1.11.x release links to the commit message.

I did do a cursory audit to make sure the changes related to `FLATPAK_BINARY` were applied in the same places the patch was touching.

Looking into how to use `wrapProgram`. I'm not very familiar with the codebase, so please let me know if you spot a better way.
