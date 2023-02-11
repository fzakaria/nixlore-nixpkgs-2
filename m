From: "balacij" <balacij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sat, 11 Feb 2023 20:27:20 +0000
Message-ID: <140774.c1426870151@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1426870151
X-GitHub-Login: balacij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @srid, thank you. Yes, it seemingly continuously rebuilds the plugins for `haskell-language-server` until my computer runs out of memory and kills the build.
