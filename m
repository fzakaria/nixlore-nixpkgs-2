From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: force the user to set system.stateVersion
Date: Wed, 20 Dec 2023 02:40:48 +0000
Message-ID: <149877.c1863763448@nixpkgs.nixlore.dev>
In-Reply-To: <149877@nixpkgs.nixlore.dev>
References: <149877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149877#issuecomment-1863763448
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually never mind. While `stateVersion` is overall kind of bad, we should make it mandatory to prevent automatic breakages. This is orthogonal to a redesign of it.
