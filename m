From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-add ghcjs
Date: Fri, 13 Aug 2021 21:45:03 +0000
Message-ID: <133271.c898735487@nixpkgs.nixlore.dev>
In-Reply-To: <133271@nixpkgs.nixlore.dev>
References: <133271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133271#issuecomment-898735487
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FTR: With [haskell.nix](https://input-output-hk.github.io/haskell.nix/), one can use GHCJS 8.10.5 via

```
nix-build -A projectCross.ghcjs.hsPkgs.your-package-name.components.exes.your-exe-name
```
