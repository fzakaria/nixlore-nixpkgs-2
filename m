From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package removal request
Date: Thu, 05 Aug 2021 03:36:24 +0000
Message-ID: <132610.c893137394@nixpkgs.nixlore.dev>
In-Reply-To: <132610@nixpkgs.nixlore.dev>
References: <132610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132610#issuecomment-893137394
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it helps out at all, I can submit a patch upstream to remove your misinformed hash check system and replace it with something which does not cause you issues and reports, perhaps a version number, a commit hash, or a timestamp. Otherwise I can implement a way to keep this hash up to date and persistently mirroring the AppImage most equivilent to the revision we are packaging if you would prefer to avoid breaking your mistaken system.

It is up to other maintainers of nixpkgs if they wish to keep this patch in place, but it is in my opinion that it should remain, and I hope descisions regarding the "ambee" Python package and Home Assistant suite set a precedent of prioritizing the NixOS users and community over the odd descision making of some developers.

I will gladly contribute my time to investigating reproducible builds, fixing your broken compatibility checks, or working around them by mirroring more relevant hashes, but none of it towards an outcome where NixOS users are forced to use an AppImage to play osu! online. If it is removed from nixpkgs, I will take the same stance in my own package overlay which I will distribute to any NixOS osu! players, I do not want to cause any additional issues for you and your system, but if you do not want me distributing fixed copies of you game, I suggest you change your license.
