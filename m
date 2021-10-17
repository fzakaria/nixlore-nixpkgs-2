From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: Refactor update.py
Date: Sun, 17 Oct 2021 21:06:01 +0000
Message-ID: <142027.c945194822@nixpkgs.nixlore.dev>
In-Reply-To: <142027@nixpkgs.nixlore.dev>
References: <142027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142027#issuecomment-945194822
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb I've noticed some issues with `update.py` ; for instance, if `experimental` and `stable` are on the same version (happens pretty commonly) then `nix-prefetch-url` is run twice as many times as needs be.

I'd be happy to fix that, and a few other issues I've noticed, but I think I'd need to refactor a large part of the script; would such a PR be welcome?
