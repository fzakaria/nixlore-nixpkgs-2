From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_17-bin: add support for aarch64-darwin
Date: Fri, 31 Dec 2021 21:19:47 +0000
Message-ID: <152840.c1003452881@nixpkgs.nixlore.dev>
In-Reply-To: <152840@nixpkgs.nixlore.dev>
References: <152840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152840#issuecomment-1003452881
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the correctness of Julia's numerics is of paramount importance to me, and a number of those tests are failing on aarch64-darwin independent of the nix build.

I'm going to switch this to a "draft" PR with the intention of revisiting once Julia actually passes its own test suite on aarch64-darwin. In the meantime I'm not sure that I can trust Julia running on aarch64-darwin even if I managed to get it packaged.
