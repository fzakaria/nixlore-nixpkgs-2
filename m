From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Sat, 08 Oct 2022 01:29:22 +0000
Message-ID: <194578.c1272190271@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1272190271
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for digging into @miangraham I've incorporated your feedback/patch to the PR to then try to get some plugins working.
@raphaelr I've added `qtwayland` to `buildInputs` or do we need a condition here?

Can I just remove obs-websocket plugin from nixpkgs to drop it or is there some kind of option where we should do this depending on obs-studio version for backwards-compatibility? Should this be added to this PR or a separate referenced here?
