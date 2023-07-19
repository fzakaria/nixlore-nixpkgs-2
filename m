From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/stage-1: chase symlinks when copying binaries
Date: Wed, 19 Jul 2023 20:38:00 +0000
Message-ID: <244177.c1642723017@nixpkgs.nixlore.dev>
In-Reply-To: <244177@nixpkgs.nixlore.dev>
References: <244177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244177#issuecomment-1642723017
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently unable to proceed with changing anything about my NixOS system config due to this bug (I should have switched my configuration.nix to flakes by now, in which case I could have just pinned to a prior commit, but after 2 attempts which failed in the past, it got tabled for the time being... of course, now, regretfully), since I cannot pin to a commit prior to this bug borking my system rebuilds, and use zfs on root. Did this really get merged into master while still failing some tests? (maybe these were "non-main-test-suite" tests? Sorry about my unfamiliarity.) Thanks in advance for any attention paid to this so I can get unblocked
