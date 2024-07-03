From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Wed, 03 Jul 2024 12:17:23 +0000
Message-ID: <230588.c2205941268@nixpkgs.nixlore.dev>
In-Reply-To: <230588@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#issuecomment-2205941268
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil If we don't make `importApply` the norm, users will keep running into dependency injection problems.
- https://github.com/NixOS/nix/issues/11008

Note that it's not unique to flakes, but any framework that collects modules into attrsets for publishing.
