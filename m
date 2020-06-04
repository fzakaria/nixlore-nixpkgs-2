From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.ghcide: 0.1.0 -> 0.2.0 (fix build)
Date: Thu, 04 Jun 2020 01:23:19 +0000
Message-ID: <89447.c638545067@nixpkgs.nixlore.dev>
In-Reply-To: <89447@nixpkgs.nixlore.dev>
References: <89447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89447#issuecomment-638545067
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn In general we don't modify the `hackage-packages.nix` file manually, but wait for the automatic daily update thing to run.  (Which is slightly annoying, because it is hard to test that the PR will actually work.)

Could you remove the changes to `hackage-packages.nix` from this PR?

Once you do that, I'll merge this in.
