From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: allow containers with long names to create private networks
Date: Thu, 25 Feb 2021 21:12:54 +0000
Message-ID: <100433.c786212489@nixpkgs.nixlore.dev>
In-Reply-To: <100433@nixpkgs.nixlore.dev>
References: <100433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100433#issuecomment-786212489
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaargh, sorry, I'm dumb. It's already too long ago - I forgot long names are only enabled on new kernels.

I locally cherry-picked the commit into master and successfully ran the test.

Can you:
 - Add the test to `nixos/tests/all-tests.nix`, so it appears in the `nixosTests` attrset
 - put the comment removal in a separate commit
