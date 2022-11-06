From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.11.39 -> 3.11.48
Date: Sun, 06 Nov 2022 22:55:31 +0000
Message-ID: <199886.c1304917366@nixpkgs.nixlore.dev>
In-Reply-To: <199886@nixpkgs.nixlore.dev>
References: <199886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199886#issuecomment-1304917366
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No that is not enough. If you add cmake then the package fails to find `stb` headers since there is no pkgconfig file in the current package. A cherry-pick isn't applicable since the master branch uses `makePkgconfigItem` which doesn't exist in 22.05.

The wayland bump is required to update but we could maybe go to the latest version that still supports 1.20.0.
