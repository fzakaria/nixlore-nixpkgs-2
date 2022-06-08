From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luarocks: 3.8.0 -> 3.9.0
Date: Wed, 08 Jun 2022 05:48:48 +0000
Message-ID: <176375.c1149490278@nixpkgs.nixlore.dev>
In-Reply-To: <176375@nixpkgs.nixlore.dev>
References: <176375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176375#issuecomment-1149490278
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a 2nd glance the commit history doesn't look so bad, but:

1. commit [`passing custom env`](https://github.com/NixOS/nixpkgs/pull/176375/commits/ab48a4e5fe3f197cef63c33b6484a21a60b646d1) doesn't have a `luarocks:` prefix, and the `src` written there seems like part of a debugging thing - I'd squash it.
2. Commit [`luarocks-nix: bump package due to the luarocks rebase`](https://github.com/NixOS/nixpkgs/pull/176375/commits/c7892c683bbfcd2286a2249d2b2e96e07727204a) doesn't follow the version bump guidelines for unstable packages..
