From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agate: 3.0.1 -> 3.0.2
Date: Fri, 16 Apr 2021 16:02:27 +0000
Message-ID: <118813.c821278914@nixpkgs.nixlore.dev>
In-Reply-To: <118813@nixpkgs.nixlore.dev>
References: <118813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118813#issuecomment-821278914
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac looks like agate is broken:
```
hash mismatch in fixed-output derivation '/nix/store/7p86s96yi8rby24xxwqd4lcvvi391sm6-agate-3.0.2-vendor.tar.gz':
  wanted: sha256:1h2p1nfg7bs9dvy4853b9x450mxp3ibbs7kcbzb53y2y070vnnv5
  got:    sha256:0jln4xq6f4zhmys02c05z9ijvqmsg3ip7ylb41hiikwsx2a69v0h
```
