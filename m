From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: node-gyp fails to build due to hardcoded Xcode SDK paths in patch
Date: Mon, 26 Jun 2023 18:53:23 +0000
Message-ID: <239371.c1608056400@nixpkgs.nixlore.dev>
In-Reply-To: <239371@nixpkgs.nixlore.dev>
References: <239371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239371#issuecomment-1608056400
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you're experiencing this when just running `npm`/`yarn` plain rather than in a Nix derivation

Yeah we should probably make this patch dependent on whether or not we're in a Nix build I suppose
