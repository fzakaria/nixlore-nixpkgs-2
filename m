From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.35 -> 0.3.36
Date: Thu, 16 Sep 2021 16:40:14 +0000
Message-ID: <138160.c921059923@nixpkgs.nixlore.dev>
In-Reply-To: <138160@nixpkgs.nixlore.dev>
References: <138160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138160#issuecomment-921059923
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the root-level meson.build did not get updated with the new version upstream so everything still reports 0.3.35. Paths still point to the 0.3.36 package and everything seems to work fine.

EDIT: upstream already has a patch for the build file, will wait a bit to see if they amend the release tag or if we should just pull that patch in manually
