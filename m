From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-yarn-deps: Fix handling of scoped packages
Date: Tue, 21 Nov 2023 21:07:45 +0000
Message-ID: <257337.c1821681395@nixpkgs.nixlore.dev>
In-Reply-To: <257337@nixpkgs.nixlore.dev>
References: <257337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257337#issuecomment-1821681395
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg failed because fetcher should probably set `SSL_CERT_FILE` like the others, now that #257513 was merged and Node.js no longer uses the built-in ones... (and this probably means _all_ yarn fetchers are failing/unreproducible FODs right now...)

I'll open a separate PR to fix that since it is orthogonal to this PR
