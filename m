From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: check go.sum is up-to-date
Date: Fri, 09 Oct 2020 15:30:26 +0000
Message-ID: <100013.c706249185@nixpkgs.nixlore.dev>
In-Reply-To: <100013@nixpkgs.nixlore.dev>
References: <100013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100013#issuecomment-706249185
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many package owners don't do `go mod tidy` so this will force package maintainers to have to patch go.sum
 IMO since we're locked on a specific commit of aby package, and we run `go mod vendor` it should produce a reproducible build. Have you found an edge case where it does not?
