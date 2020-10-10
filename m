From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: check go.sum is up-to-date
Date: Sat, 10 Oct 2020 04:36:02 +0000
Message-ID: <100013.c706486117@nixpkgs.nixlore.dev>
In-Reply-To: <100013@nixpkgs.nixlore.dev>
References: <100013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100013#issuecomment-706486117
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many package owners don't do `go mod tidy` so this will force package maintainers to have to patch go.sum
> IMO since we're locked on a specific commit of aby package, and we run `go mod vendor` it should produce a reproducible build. Have you found an edge case where it does not?

I just find it annoying that sometimes nix-build success, but "go build -mod=readonly" fails, how about make it optional, add an argument “checkGoSum”?
