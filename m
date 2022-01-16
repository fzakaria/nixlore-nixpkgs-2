From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitless.src: fix sha
Date: Sun, 16 Jan 2022 16:11:00 +0000
Message-ID: <153552.r853694056@nixpkgs.nixlore.dev>
In-Reply-To: <153552@nixpkgs.nixlore.dev>
References: <153552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153552#pullrequestreview-853694056
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```session
$ nix-prefetch-url --unpack https://github.com/gitless-vcs/gitless/archive/refs/tags/v0.8.8.tar.gz
unpacking...
path is '/nix/store/kpkmldd3pwdy5mm22vph9k2aqwff41yy-v0.8.8.tar.gz'
048kl27zjr68hgs70g3l98ci9765wxva6azzrhcdys7nsdd493n6

$ nix to-sri sha256:048kl27zjr68hgs70g3l98ci9765wxva6azzrhcdys7nsdd493n6
sha256-xo5EWtP2aN8YzP8ro3bnxZwUGUp0PHD0g8hk+Y+gExE=

```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
