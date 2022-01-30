From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.12.2 -> 0.12.3
Date: Sun, 30 Jan 2022 16:48:43 +0000
Message-ID: <156505.c1025182961@nixpkgs.nixlore.dev>
In-Reply-To: <156505@nixpkgs.nixlore.dev>
References: <156505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156505#issuecomment-1025182961
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.12.3 looks like its go 1.17 too so should be fine

https://github.com/juanfont/headscale/blob/v0.12.3/go.mod#L3

You can check all-packages.nix to see if go 1.17 is passed in.
IDK if you can prompt the bot to try update again though
