From: "haraldh" <haraldh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make vendorSha256 or vendorHash optional in buildGoModule
Date: Fri, 15 Sep 2023 10:25:42 +0000
Message-ID: <186910.c1721041001@nixpkgs.nixlore.dev>
In-Reply-To: <186910@nixpkgs.nixlore.dev>
References: <186910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186910#issuecomment-1721041001
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is strange. Coming from the rust world with `Cargo.lock` (and no vendorSha256 equivalent), I see `go.mod` and `go.sum` ... and still I have to correct `vendorSha256` in my flake.nix every time...
