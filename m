From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.12.28 -> 0.13.0
Date: Thu, 23 Sep 2021 01:43:23 +0000
Message-ID: <139006.c925448962@nixpkgs.nixlore.dev>
In-Reply-To: <139006@nixpkgs.nixlore.dev>
References: <139006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139006#issuecomment-925448962
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't understand the netlify-cli breakage that is trying to build version 0.13.6 that isn't even out yet.
As usual safe to ignore.

There are a couple of breaking changes in this release. Some of them affect the npm package (so doesn't affect us since we use the go module). Some changing a tree shaking cli setting (does not seem major).

Note that there was a later release fixing a but with the yarn package but it can be safely ignored since we don't use it.
