From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix_2_10: enable LTO in GCC builds
Date: Fri, 15 Jul 2022 06:06:58 +0000
Message-ID: <181535.c1185207504@nixpkgs.nixlore.dev>
In-Reply-To: <181535@nixpkgs.nixlore.dev>
References: <181535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181535#issuecomment-1185207504
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How much longer is the build time with LTO enabled?

Note that AFAIK LTO is not tested in the nix CI, so we may run into regressions sometimes, maybe? Though I don't expect much impact in general.
