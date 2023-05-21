From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.10.4 -> 8.10.6
Date: Sun, 21 May 2023 10:06:54 +0000
Message-ID: <232718.c1556137931@nixpkgs.nixlore.dev>
In-Reply-To: <232718@nixpkgs.nixlore.dev>
References: <232718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232718#issuecomment-1556137931
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how I feel about dropping `NIXOS_OZONE_WL` from 1p entirely. I appreciate that this is quite buggy, but also simultaneously for my 1p use cases I've not actually ran into any of those problems. Have you brought it up via their support email? I found their replies there were more helpful when I had appindicator issues with one of the older releases.

That said, 1p does seem super flaky under wayland still, I've not had a crash since I opened this PR (which is not a useful timescale yet really), but prior to that opening quick access did result in a crash about a 3rd of the time. I'm not sure if there's a useful space to put a warning about this into nixos docs.
