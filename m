From: "trevorwhitney" <trevorwhitney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: build with go1.20
Date: Wed, 01 Mar 2023 17:40:17 +0000
Message-ID: <214355.c1450570866@nixpkgs.nixlore.dev>
In-Reply-To: <214355@nixpkgs.nixlore.dev>
References: <214355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214355#issuecomment-1450570866
X-GitHub-Login: trevorwhitney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into something similar with `golangci-lint-1.51.2`. If using go 1.20, you must also build golangci-lint with 1.20. The default package from nixpkgs is built against go 1.19, and results in unbound memory usage if using go 1.20: https://github.com/golangci/golangci-lint/issues/3582
