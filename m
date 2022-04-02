From: "oati" <oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sanic: enable since GHSA-7p79-6x2v-5h88 is resolved
Date: Sat, 02 Apr 2022 21:54:38 +0000
Message-ID: <166594.c1086730718@nixpkgs.nixlore.dev>
In-Reply-To: <166594@nixpkgs.nixlore.dev>
References: <166594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166594#issuecomment-1086730718
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But have you seen what 20.12.6 does to "fix" it? [sanic-org/sanic#2400](https://github.com/sanic-org/sanic/pull/2400)

Oh, I never saw that :/

The reason I was looking into this was that spaCy depends on sanic, but nix fails to find sanic in 3.10. It looks like spaCy supports 3.10, so I'm wondering if this would still be worth it.
