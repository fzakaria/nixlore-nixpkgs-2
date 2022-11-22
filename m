From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"lib/trivial:_fix_'error:_cannot_decode_?= =?utf-8?q?virtual_path_'/nix/sto=E2=80=A6?=
Date: Tue, 22 Nov 2022 17:21:50 +0000
Message-ID: <202370.c1324011832@nixpkgs.nixlore.dev>
In-Reply-To: <202370@nixpkgs.nixlore.dev>
References: <202370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202370#issuecomment-1324011832
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I wouldn't advocate for blocking such a change on the basis of my or anyone else's use, but when I started using nix this was (at least in my eyes and based on friends' recommendations) common enough that I opted to follow the idea. If this behaviour is unintentional, I think it still warrants a deprecation notice and a planned removal - e.g. by 23.05 - rather than just dropping it overnight because it wasn't meant to be supported in the first place.

I don't follow nix development closely enough to have known that this is an intentional change before now, and I don't recall seeing any mention of this in release notes either - so to me, this comes out of nowhere and breaks my systems with no prior warning.
