From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Wed, 12 Oct 2022 10:13:28 +0000
Message-ID: <194578.c1275926465@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1275926465
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can I do it within this PR (in an additional commit) as the plugin will be removed with the upgrade to OBS28 or should it be another depending PR (like `librist` and `libajantv2`)
> 
> Do it in this PR; if you do it in a new PR master becomes broken (no obs-websocket but also no OBS 28).

Done in separate commit within this PR

> Great to see a new OBS coming in. +1 Can you rebase this PR? Otherwise, the build runs into:

Rebased on current master
