From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail, kontact: wrap external executable dependencies
Date: Sun, 27 Jun 2021 13:06:56 +0000
Message-ID: <127728.c869158821@nixpkgs.nixlore.dev>
In-Reply-To: <127728@nixpkgs.nixlore.dev>
References: <127728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127728#issuecomment-869158821
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we possibly get someone from upstream involved in this discussion or at least try to get one started on #kde-devel:kde.org?

If you can get someone interested in that, more ideas from new people are welcome. Although I'm not that sure whether we can get upstream interested in adopting some more complicated approach just to serve a quirky distro like us.

What we'd need is build-time discovery of the required binaries, making their path a build parameter that is then compiled directly into the code. I don't know whether CMake can do that. If this can be brought upstream and KDE devs are willing to also adopt such coding conventions for their future changes, it'd be compatible with classic FHS distros as well as the binary path there is always the same anyways. But the *if* part is the important one.
