From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.anthropic: 0.3.6 -> 0.3.8; add patch for pytest-asyncio
Date: Thu, 10 Aug 2023 13:30:25 +0000
Message-ID: <248354.c1673230601@nixpkgs.nixlore.dev>
In-Reply-To: <248354@nixpkgs.nixlore.dev>
References: <248354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248354#issuecomment-1673230601
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- pentestgpt
- pentestgpt.dist
- python310Packages.langchain
- python310Packages.langchain.dist

  4 packages built:

- python310Packages.anthropic
- python310Packages.anthropic.dist
- python311Packages.anthropic
- python311Packages.anthropic.dist

The build fails because of numba.
