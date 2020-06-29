From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_testing_bcachefs: 5.3 -> 5.7
Date: Mon, 29 Jun 2020 20:52:38 +0000
Message-ID: <91749.c651358494@nixpkgs.nixlore.dev>
In-Reply-To: <91749@nixpkgs.nixlore.dev>
References: <91749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91749#issuecomment-651358494
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thank you! Looks all good to me. There's actually a small test suite you can run from your checkout like this, if you didn't know: `nix-build ./nixos/tests/bcachefs.nix` -- mine's still building.

cc @eadwu as the last person who touched this -- any reason not to bump from 5.3 -> 5.7?
