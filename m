From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustPlatform.buildRustPackage` removes hidden directories from submodules during dependency vendoring when `cargoSha256` is used
Date: Tue, 28 Feb 2023 22:07:16 +0000
Message-ID: <218424.c1448988766@nixpkgs.nixlore.dev>
In-Reply-To: <218424@nixpkgs.nixlore.dev>
References: <218424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218424#issuecomment-1448988766
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See here for the resulting package that uses `cargoHash` https://github.com/dadada/nixpkgs/commit/92e46cc88976fc7901567eac920116c0063d1882
