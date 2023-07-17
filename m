From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-bin: 0.5.3 -> 0.5.4; follow upstream on platforms
Date: Mon, 17 Jul 2023 15:47:52 +0000
Message-ID: <243827.c1638409919@nixpkgs.nixlore.dev>
In-Reply-To: <243827@nixpkgs.nixlore.dev>
References: <243827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243827#issuecomment-1638409919
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh right, eradicating randomness in TLS handshake is probably too large of a task, pity…

Their upstream tests already calculate a fingerprint from the handshake using the non-random parts and compares against actual captures from the versions it attempts to impersonate. So random values in the handshake isn't really the problem

> (Then I just want binary version as a quick-check if the source build ever doesn't seem to suffice, so that it's clear on which side is the issue)

So you mean attempt to run their upstream tests against the binary build too? (I'm just not following very well, my apologies)
