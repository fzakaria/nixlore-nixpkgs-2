From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: add patch to support ZFS zstd compression on root
Date: Sun, 14 Jul 2024 17:20:58 +0000
Message-ID: <246363.c2227419519@nixpkgs.nixlore.dev>
In-Reply-To: <246363@nixpkgs.nixlore.dev>
References: <246363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246363#issuecomment-2227419519
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan I don't even use ZFS, just looked around for PRs to `grub2`, because I probably need to add a patch to fix a recently introduced problem with XFS (https://git.savannah.gnu.org/cgit/grub.git/commit/?id=68dd65cfdaad08b1f8ec01b84949b0bf88bc0d8c), and noticed a related ZFS patch in the upstream commit log.  Obviously, when the patch is already included in upstream sources (even unreleased), there are much less concerns that the patch would be abandoned and left to bitrot (although there is still some chance that the upstream developers decide to revert the patch for some reason).
