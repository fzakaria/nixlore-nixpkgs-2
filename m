From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cglm: install correct include/lib dir in pkg-config
Date: Fri, 16 Sep 2022 14:17:24 +0000
Message-ID: <190982.c1249421404@nixpkgs.nixlore.dev>
In-Reply-To: <190982@nixpkgs.nixlore.dev>
References: <190982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190982#issuecomment-1249421404
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the expression will need some cleanup after this PR collided with [3bf5a3c](https://github.com/NixOS/nixpkgs/commit/3bf5a3cecfe22d1a26662edad3e235a7cb2550e2). (Currently not in `master` branch yet, just in `staging-next`.)

Ah, so more people ran into this problem :sweat_smile:

The fix in https://github.com/NixOS/nixpkgs/commit/3bf5a3cecfe22d1a26662edad3e235a7cb2550e2 seems to be functionally equal to this PR. Which patch should be accepted?

I'm fine with creating a revert for my PR, but the other patch should then still be applied to master as well?
