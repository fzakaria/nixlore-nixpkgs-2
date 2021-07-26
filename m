From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: package.cache.lock file "hLock: invalid argument" error with ghc8104 in WSL1
Date: Mon, 26 Jul 2021 07:21:06 +0000
Message-ID: <130731.c886445768@nixpkgs.nixlore.dev>
In-Reply-To: <130731@nixpkgs.nixlore.dev>
References: <130731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130731#issuecomment-886445768
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 it is WSL1. I was able to mitigate the issue by switching to nixos-shell as my remote builder for scenarios where I have to build for WSL1, i. e. switches ` --option builders 'ssh-ng://nixos-shell' --argstr system x86_64-linux --max-jobs 0` with home-manager.
