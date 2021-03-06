From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cython: 0.29.21 -> 0.29.22, backport Cython 3.0 trashcan support
Date: Sat, 06 Mar 2021 15:18:13 +0000
Message-ID: <115200.c791970373@nixpkgs.nixlore.dev>
In-Reply-To: <115200@nixpkgs.nixlore.dev>
References: <115200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115200#issuecomment-791970373
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh I just noticed #114452 while rebasing patches that depended on this. I am afraid the cypari2 upgrade there could cause Sage test failures, so can this land on staging-next directly? 

No, its too big a rebuild and staging-next has been stuck already too long.

> If not, I would be grateful if you could drop the cypari2 update from #114452 (7a3db26) so I could land it on staging along with Sage test fixes. Thanks!

Feel free to open a PR with a revert if it is needed. I see now it isn't the first time.
