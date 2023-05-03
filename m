From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add aliases
Date: Wed, 03 May 2023 13:26:41 +0000
Message-ID: <229639.r1410896341@nixpkgs.nixlore.dev>
In-Reply-To: <229639@nixpkgs.nixlore.dev>
References: <229639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229639#pullrequestreview-1410896341
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've checked that running `nix build "github:lilyinstarlight/nixpkgs/feature/node-aliases#nodePackages.@githubnext/github-copilot-cli"` properly throws an error `'nodePackages.@githubnext/github-copilot-cli' has been promoted to a top-level 'github-copilot-cli' attribute`, and it does not affect other packages in the `nodePackages` set

Reviewed-by: ehllie <ehllie@users.noreply.github.com>
