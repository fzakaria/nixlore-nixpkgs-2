From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpsd: 3.16 -> 3.21
Date: Fri, 04 Dec 2020 22:51:32 +0000
Message-ID: <105835.c739064726@nixpkgs.nixlore.dev>
In-Reply-To: <105835@nixpkgs.nixlore.dev>
References: <105835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105835#issuecomment-739064726
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest commit fixes foxtrotgps by moving from source tarball to a more up to date bzr revision that supports gpsd v3.20, and applies a small patch to support v3.21. That's the last of the broken packages, in all their cases the problem was API changes between gpsd 3.16 and 3.21. Direwolf just had to be updated to the newest release, qlandkartegt is abandoned upstream and needed patches, foxtrotgps hasnt added support for the newest api release.
