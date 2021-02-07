From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbxplorer: 2.1.46 -> 2.1.49 & btcpayserver: 1.0.5.9 -> 1.0.6.8
Date: Sun, 07 Feb 2021 20:56:55 +0000
Message-ID: <112319.r585074600@nixpkgs.nixlore.dev>
In-Reply-To: <112319@nixpkgs.nixlore.dev>
References: <112319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112319#pullrequestreview-585074600
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm getting the same `deps.nix` results when running `update.sh` for `nbxplorer` and `btcpayserver` (with the mentioned manual edit).

The package builds and passes the nix-bitcoin VM test suite.
You can run the tests with [this self-contained script](https://gist.github.com/c98d4a0a5d47db247a0ad5592b516b73).

I've [reported the](https://github.com/btcpayserver/btcpayserver/issues/2262) `dotnet restore` bug.

Reviewed-by: erikarvstedt <erikarvstedt@users.noreply.github.com>
