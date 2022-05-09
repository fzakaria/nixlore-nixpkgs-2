From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has a broken dependency
Date: Mon, 09 May 2022 11:48:13 +0000
Message-ID: <166553.c1120996640@nixpkgs.nixlore.dev>
In-Reply-To: <166553@nixpkgs.nixlore.dev>
References: <166553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166553#issuecomment-1120996640
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell.compiler.ghcjs` should compile again. The bootstrap `ghcjs` is additionally built by Hydra, so only the GHC bundled libraries will need to be compiled (which is an improvement to before at least).
