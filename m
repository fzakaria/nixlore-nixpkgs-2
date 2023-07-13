From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Thu, 13 Jul 2023 12:42:36 +0000
Message-ID: <243027.r1528350786@nixpkgs.nixlore.dev>
In-Reply-To: <243027@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#pullrequestreview-1528350786
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build is a bit difficult.
I found that we need `darwin.cctools` for `nativeBuildInputs` and `darwin.apple_sdk.frameworks.CoreServices` for `buildInputs`.
But I still can't build it. It would be better to ping darwin maintainers or mark it as broken.
