From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix-prefetch-docker: fix cross-platform use
Date: Wed, 15 Feb 2023 22:33:23 +0000
Message-ID: <216188.c1432155487@nixpkgs.nixlore.dev>
In-Reply-To: <216188@nixpkgs.nixlore.dev>
References: <216188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216188#issuecomment-1432155487
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a great error message then, but that seems to be skopeo's responsibility, not ours.
Could you add your example as a regression test in `pkgs/build-support/docker/test/fetchDocker-tests.nix`?
