From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: Refactor update.py
Date: Sun, 24 Oct 2021 07:21:06 +0000
Message-ID: <142027.c950274751@nixpkgs.nixlore.dev>
In-Reply-To: <142027@nixpkgs.nixlore.dev>
References: <142027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142027#issuecomment-950274751
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply! I've been travelling for the last week or so, just catching up now.

> @lukegb I've noticed some issues with `update.py` ; for instance, if `experimental` and `stable` are on the same version (happens pretty commonly) then `nix-prefetch-url` is run twice as many times as needs be.

This isn't a super huge problem, and it's a little intentional - I tried to keep it as simple and obvious as possible. I actually run it automatically every day and push into the `factorio` branch on my fork, but I'm a little slow sometimes at actually making a PR out of it and haven't actually written the automation to do that yet (I've been meaning to just use silver-platter for this...)

> I'd be happy to fix that, and a few other issues I've noticed, but I think I'd need to refactor a large part of the script; would such a PR be welcome?

Sure - a PR would be welcome, but again: bear in mind one of the goals is to keep it as dumb as possible, even at the cost of doing redundant work.
