From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 19.3.3 -> 19.3.5
Date: Tue, 16 Jun 2020 07:02:19 +0000
Message-ID: <90559.c644573514@nixpkgs.nixlore.dev>
In-Reply-To: <90559@nixpkgs.nixlore.dev>
References: <90559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90559#issuecomment-644573514
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have the hardware to test compilation of everything that depends on this change in a reasonable amount of time, but I did build and test KDE on top of it.

I don't think recompiling reverse dependencies is worth checking.  Running with the 19.3.5 driver on various GPU seems much more worthwhile (even if running SW were compiled against 19.3.3).  There's actually precedent that in the past such patch bump in mesa caused too many problems on a nixos stable release and it had to be reverted.
