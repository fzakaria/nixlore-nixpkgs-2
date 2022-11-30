From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headscale: 0.16.4 -> 0.17.0
Date: Wed, 30 Nov 2022 11:26:47 +0000
Message-ID: <203694.c1332006176@nixpkgs.nixlore.dev>
In-Reply-To: <203694@nixpkgs.nixlore.dev>
References: <203694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203694#issuecomment-1332006176
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/juanfont/headscale/blob/eb072a1a74f0bb605d23c31fbe6f26acab99bd3d/integration_cli_test.go#LL32C3-L32C57

Adding `checkFlags = [ "-short" ];` works fine

if you could put it under `ldflags` or `nativeBuildInputs` that'd be good
