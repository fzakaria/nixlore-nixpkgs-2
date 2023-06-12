From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: disable failing test `test.fileclone` on aarch64-darwin
Date: Mon, 12 Jun 2023 13:05:19 +0000
Message-ID: <237145.c1587306695@nixpkgs.nixlore.dev>
In-Reply-To: <237145@nixpkgs.nixlore.dev>
References: <237145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237145#issuecomment-1587306695
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh that's really strange, flaky tests are a huge pain to deal with 😞. ~~The builds in hydra (for aarch64-darwin) have been successful since March, so I think it'd be better to keep it enabled: https://hydra.nixos.org/job/nixpkgs/staging-next/python310Packages.debugpy.aarch64-darwin/all.~~

~~It seems like you may have just caught a gap where it wasn't finished building?~~

EDIT: Oh oops - wrong package sorry!

I'm curious though, what filesystem are you using on your mac for the nix store? I think it should just default to APFS? - which should support file cloning.
