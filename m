From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaml-cpp: 0.7.0 -> 0.8.0
Date: Thu, 02 Nov 2023 18:43:24 +0000
Message-ID: <249947.c1791333686@nixpkgs.nixlore.dev>
In-Reply-To: <249947@nixpkgs.nixlore.dev>
References: <249947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249947#issuecomment-1791333686
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OpenColorIO checks which extensions are supported by the CPU at runtime, so it should actually be fine to enable all of them.

Is there a reason why we disabled all the AVX ones then? Or just uncertainty about how this worked?

I guess for the `SSE2NEON` one, a comment about it requiring another download & `FetchContent` handling would also be good, to explain why we're turning only that one off. If you *could* still get it working that be great, but it's new functionality so disabling it for now seems fine to me.

(`nixpkgs-review` still running, has some large - size and time - rebuilds)
