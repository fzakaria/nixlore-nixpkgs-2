From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncoid: handle syncing dataset without a parent
Date: Wed, 27 Jul 2022 16:56:16 +0000
Message-ID: <180111.r1052838302@nixpkgs.nixlore.dev>
In-Reply-To: <180111@nixpkgs.nixlore.dev>
References: <180111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180111#pullrequestreview-1052838302
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes seems to work fine on my system.

We also have the tests for `sanoid` as well as `syncoid` in `nixos/tests/sanoid.nix`, running the tests on this branch (`nix-build -A sanoid.tests`) seems to work just fine.

However, I'm thinking if it would be a good idea to add a test-case for the use-case implemented here.

Reviewed-by: etu <etu@users.noreply.github.com>
