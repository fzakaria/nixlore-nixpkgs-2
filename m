From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Thu, 29 Dec 2022 21:31:41 +0000
Message-ID: <208227.c1367595032@nixpkgs.nixlore.dev>
In-Reply-To: <208227@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#issuecomment-1367595032
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> introduce `types.recursive` first

This would certainly help them. `types.recursive` can be available on all supported Nixpkgs versions in about half a year. If we work with them in the meanwhile, we can turn on this feature around that time as well.

> time to fix their recursive types

Maybe add the new behavior behind a feature flag? That way projects can opt in early, prepare, and give feedback. We could implement those with a bit of `lib.extend` machinery. It would be nice to make it somewhat consistent with `nixos/lib/default.nix` aka `nixpkgsFlake.lib.nixos`, if possible.
