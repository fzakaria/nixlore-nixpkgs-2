From: "m9tdev" <m9tdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: 2.9.2 -> 2.14.1
Date: Mon, 31 Oct 2022 22:45:39 +0000
Message-ID: <198849.c1297781929@nixpkgs.nixlore.dev>
In-Reply-To: <198849@nixpkgs.nixlore.dev>
References: <198849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198849#issuecomment-1297781929
X-GitHub-Login: m9tdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` is using go 1.17 on my system, but when building a flake with the current commit sha as input it will use go 1.19, which is the version go-mockery needs with the included patch.
