From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Sun, 19 Mar 2023 21:16:56 +0000
Message-ID: <221851.c1475402421@nixpkgs.nixlore.dev>
In-Reply-To: <221851@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#issuecomment-1475402421
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be interesting if there was a way to enable JIT in the NixOS module without having to find out the existing PostgreSQL version wrt to stateVersion

it should be relatively trivial considering that we generate `_jit`-derivations out of the existing postgrtesql packages: https://github.com/NixOS/nixpkgs/pull/221851/files#diff-b2d51596507a2d6c94ff9a31c0b3fab6b254d2589bb802d92fbcc1221e876b10R331-R340

Just didn't think it'd be actually needed, but I guess that's just me pinning my postgres manually :) 
Will update tomorrow.
