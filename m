From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Fix streamLayeredImage for symlinks
Date: Mon, 04 Jan 2021 19:45:07 +0000
Message-ID: <108416.c754177848@nixpkgs.nixlore.dev>
In-Reply-To: <108416@nixpkgs.nixlore.dev>
References: <108416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108416#issuecomment-754177848
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you turn your example from the issue into a regression test?
Those are in `nixos/tests/docker-tools.nix`. You can add the image to `pkgs/build-support/docker/examples.nix` (or a new file for regression test images if you like).

The fix seems to make sense, but I'd appreciate a review by @utdemir.
