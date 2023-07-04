From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidfuzz: 1.5.0 -> 1.6.0
Date: Tue, 04 Jul 2023 10:30:09 +0000
Message-ID: <137296.c1619985475@nixpkgs.nixlore.dev>
In-Reply-To: <137296@nixpkgs.nixlore.dev>
References: <137296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137296#issuecomment-1619985475
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Missing numpy in propagatedBuildInputs which makes spotdl fail to build.

Do we really need `numpy` in `propagatedBuildInputs`? Because it makes `poetry` depends on `numpy` which is quite heavy. I feel like the issue lies in `spotdl`, not `rapidfuzz`.
