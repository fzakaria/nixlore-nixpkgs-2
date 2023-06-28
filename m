From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: unstable-2023-05-19 -> unstable-2023-06-26
Date: Wed, 28 Jun 2023 11:11:53 +0000
Message-ID: <240285.c1611212830@nixpkgs.nixlore.dev>
In-Reply-To: <240285@nixpkgs.nixlore.dev>
References: <240285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240285#issuecomment-1611212830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the limiter, I'm not sure how that would be integrated properly into the NixOS module as the module defaults to searx instead of searxng but the limiter is (as of now) a searxng-specific feature.

We should probably switch that over at some point, searx is pretty dead right now.
And we could check if the pname of the package option matches searxng.
