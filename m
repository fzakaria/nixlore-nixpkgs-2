From: "yaymukund" <yaymukund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.matklad.rust-analyzer: Extension fails to activate
Date: Sun, 08 Aug 2021 10:41:18 +0000
Message-ID: <132938.c894777566@nixpkgs.nixlore.dev>
In-Reply-To: <132938@nixpkgs.nixlore.dev>
References: <132938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132938#issuecomment-894777566
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I've been looking at this since yesterday. I *think* we need to pin rollup to 2.51 and/or update plugin-commonjs to 19 to avoid https://github.com/rollup/rollup/issues/4195 / https://github.com/npm/node-semver/issues/318 - I am presently regenerating node-packages.nix to test this fix.

I think you are right that my 08-02 update introduced the regression. I apologize, ~can cut a revert PR later today if my fix doesn't work and if this would be desirable.~ The fix seems to work!
