From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellify: init at 0.10.0.3
Date: Sun, 27 Aug 2023 00:43:28 +0000
Message-ID: <251626.r1597058768@nixpkgs.nixlore.dev>
In-Reply-To: <251626@nixpkgs.nixlore.dev>
References: <251626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251626#pullrequestreview-1597058768
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great. I am not super convinced by the comment or rather fear that this is very undiscoverable or potentially confusing. We don't prefix any other binary in nixpkgs with nix- just to signify that it was installed with nix. But I see your usecase, you are the maintainer and negative fallout is probably tiny.

One last thing: Have you confirmed with nix pathinfo that the closure is indeed small now?

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
