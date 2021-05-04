From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btcpayserver: 1.0.7.2 -> 1.1.1
Date: Tue, 04 May 2021 21:12:15 +0000
Message-ID: <121680.r651672764@nixpkgs.nixlore.dev>
In-Reply-To: <121680@nixpkgs.nixlore.dev>
References: <121680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121680#pullrequestreview-651672764
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Things tested:

- `onlyCreateDeps=1 pkgs/applications/blockchains/btcpayserver/update.sh` produces the same content as this PR.
- The package builds and the nix-bitcoin VM test succeeds.

Reviewed-by: erikarvstedt <erikarvstedt@users.noreply.github.com>
