From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: openvscode-server
Date: Fri, 15 Oct 2021 12:27:43 +0000
Message-ID: <140344.c944257490@nixpkgs.nixlore.dev>
In-Reply-To: <140344@nixpkgs.nixlore.dev>
References: <140344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140344#issuecomment-944257490
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks (@dguenther  @offlinehacker @colemickens ) can I get your help with getting this over the line?

https://github.com/ghuntley/nixpkgs/commit/3c56a426e8506e414bf2c587c54fad4b6c90379c

Problems experienced:
- esbuild continues to attempt downloading linux binaries during the compilation phase in a pure environment
