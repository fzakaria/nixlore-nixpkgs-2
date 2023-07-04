From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidfuzz: 1.5.0 -> 1.6.0
Date: Tue, 04 Jul 2023 13:33:57 +0000
Message-ID: <137296.c1620263548@nixpkgs.nixlore.dev>
In-Reply-To: <137296@nixpkgs.nixlore.dev>
References: <137296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137296#issuecomment-1620263548
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds nice! And `spotdl` can depend on `rapidfuzz` by turning on its `numpy` dependency, something like `{ rapidfuzz = rapidfuzz.override { withNumpy = true; }; }` I guess?
