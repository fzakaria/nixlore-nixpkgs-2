From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: rpp, mivisionx, meta package sets
Date: Wed, 11 Oct 2023 12:47:38 +0000
Message-ID: <260299.c1757611206@nixpkgs.nixlore.dev>
In-Reply-To: <260299@nixpkgs.nixlore.dev>
References: <260299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260299#issuecomment-1757611206
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should note that the ``_fallback.dat`` md5sums were NOT equal from output to output.
This is why we have to do two full builds. Honestly, we should just up the build output limit, even if we can't up the final output limit, so we can just process a big build into smaller derivations.
``nixpkgs-review`` incoming at some point.
