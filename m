From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: fix cross
Date: Thu, 16 Feb 2023 08:46:17 +0000
Message-ID: <216596.c1432719954@nixpkgs.nixlore.dev>
In-Reply-To: <216596@nixpkgs.nixlore.dev>
References: <216596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216596#issuecomment-1432719954
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course yes, this saves us fiddling with an additional derivation (with the downside of looking a bit messy). Actually this cross compiling issue exists for all go packages using `go generate`, which should really be fixed upstream.
