From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.taffybar: fix build
Date: Wed, 12 May 2021 12:28:22 +0000
Message-ID: <122705.c839730438@nixpkgs.nixlore.dev>
In-Reply-To: <122705@nixpkgs.nixlore.dev>
References: <122705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122705#issuecomment-839730438
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes Taffybar is a desktop component and it has a few users.
There would probably be more users but it's devillishly hard to build and more often broken than not in `nixos-unstable`.
We got it building for `nixos-20.03` and `nixos-20.09` though, and it would be nice to have a working Taffybar in `nixos-21.05` too.
I added myself to the maintainers list, FWIW, and repaired a change which broke my local config.
