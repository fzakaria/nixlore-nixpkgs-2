From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maid: init at 0.10
Date: Wed, 29 Nov 2023 20:18:20 +0000
Message-ID: <254337.r1756140319@nixpkgs.nixlore.dev>
In-Reply-To: <254337@nixpkgs.nixlore.dev>
References: <254337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254337#pullrequestreview-1756140319
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

I'm not familiar with Ruby packaging. Here are the reasons I approve this PR:
* both `maid` and `maid.passthru.tests.run` build
* the `package.nix` and `test.nix` looks sensible
* the bin functionality of the resulting derivation is good (tested according to the upstream README)

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
