From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: package.cache.lock file "hLock: invalid argument" error with ghc8104 in WSL1
Date: Mon, 26 Jul 2021 07:22:06 +0000
Message-ID: <130731.c886446384@nixpkgs.nixlore.dev>
In-Reply-To: <130731@nixpkgs.nixlore.dev>
References: <130731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130731#issuecomment-886446384
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn the issue is only reproducible within a WSL1 environment. I use a remote builder to work around the restrictions of WSL now.
Have to do some cleanup my nix store and start afresh to isolate the WSL1-only case. I'll be back with the generated derivations when I got that.
