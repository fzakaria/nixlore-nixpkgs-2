From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 0.4.0 -> 0.9.0
Date: Wed, 16 Dec 2020 19:51:44 +0000
Message-ID: <106403.r554031983@nixpkgs.nixlore.dev>
In-Reply-To: <106403@nixpkgs.nixlore.dev>
References: <106403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106403#pullrequestreview-554031983
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream uses go modules now. Could you please also update the derivation to use `buildGoModule`? And remove `deps.nix`.
