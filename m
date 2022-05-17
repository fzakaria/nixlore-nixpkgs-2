From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add enableParallelBuilding's to bootstrap packages so hashes stay the same
Date: Tue, 17 May 2022 14:27:21 +0000
Message-ID: <172962.c1128941369@nixpkgs.nixlore.dev>
In-Reply-To: <172962@nixpkgs.nixlore.dev>
References: <172962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172962#issuecomment-1128941369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> was removing / suggesting to remove these when a builder that enabled it by default (e.g. indeed cmake or meson) was used.

Yes but it should hopefully be a no-op when ``config.enableParallelBuildingByDefault`` is set and cmake/meson is used. If not I think we should fix that.
