From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Run commands with pipefail set
Date: Mon, 07 Jun 2021 18:04:47 +0000
Message-ID: <125683.c856149064@nixpkgs.nixlore.dev>
In-Reply-To: <125683@nixpkgs.nixlore.dev>
References: <125683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125683#issuecomment-856149064
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those errors are somewhat expected and happen during evaluation of nixpkgs. The tests evaluated fine and are listed [here](https://hydra.nixos.org/eval/1676118#tabs-now-fail) but many other changes were in that batch. I've checked most of them and they seem to fail for reasons unrelated to your pr.
