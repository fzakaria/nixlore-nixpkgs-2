From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Thu, 20 Oct 2022 18:18:31 +0000
Message-ID: <194578.c1285960938@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1285960938
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since many plugins aren't ported yet and the changes to the derivation seem fairly minimal, could we keep around both versions?

I've had quiet a look today but as there are fundamental changes like `stdenv.mkDerivation` vs `mkDerivation` my solution would be two separate derivations even with some duplicate code as we intend to drop 27 in the near future? Otherwise I would need some help/ideas on a more generic approach/example
