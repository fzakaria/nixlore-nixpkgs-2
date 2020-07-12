From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: add "fetchConfigured" for fetching only things required for the build
Date: Sun, 12 Jul 2020 10:20:04 +0000
Message-ID: <92302.r446865199@nixpkgs.nixlore.dev>
In-Reply-To: <92302@nixpkgs.nixlore.dev>
References: <92302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92302#pullrequestreview-446865199
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds very good to me, also agree that the `fetch` should be removed once all the derivations are switched to use `build --nobuild` instead.

Reviewed-by: uri-canva <uri-canva@users.noreply.github.com>
