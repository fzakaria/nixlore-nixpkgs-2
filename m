From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Raspberry Pi 4B SD-Card Install Image
Date: Sat, 25 Jul 2020 17:16:53 +0000
Message-ID: <93824.c663879229@nixpkgs.nixlore.dev>
In-Reply-To: <93824@nixpkgs.nixlore.dev>
References: <93824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93824#issuecomment-663879229
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me sudo didn't work any more. Could this possibly be because of this change?
> I think some shared library wasn't owned by the correct user (root).
> Edit: Can you confirm this behavior?

`fakeroot` call is required if If you're using Single User nix.
