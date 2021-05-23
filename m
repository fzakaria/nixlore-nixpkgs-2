From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atop: Add defaultText to types.package options, Fix timing-related test failures.
Date: Sun, 23 May 2021 15:52:35 +0000
Message-ID: <123926.c846584393@nixpkgs.nixlore.dev>
In-Reply-To: <123926@nixpkgs.nixlore.dev>
References: <123926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123926#issuecomment-846584393
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rmcgibbo is there an easy way to get the failure log?

Not really. I'm trying to investigate now. The condition under which this happens is when `$ nix log {drvpath}` returns nothing. It could be caused, as you said @pschyska, by some kind of failure at evaluation time.
