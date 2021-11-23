From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: only apply raspberry pi patches to raspberry pi builds
Date: Tue, 23 Nov 2021 10:42:10 +0000
Message-ID: <146634.c976388621@nixpkgs.nixlore.dev>
In-Reply-To: <146634@nixpkgs.nixlore.dev>
References: <146634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146634#issuecomment-976388621
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we shouldn't be applying any patches (unless they're for buildability with nixpkgs, but we don't have any such patches and if we need them they should be upstreamed) in the _generic `buildUBoot`_ function. And since these patches only affect raspberry-pi-specific code, I think it makes sense to move them to the raspberry-pi-specific uboot builds.
