From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow-haskell dependencies.
Date: Sat, 23 May 2020 01:16:45 +0000
Message-ID: <88604.c632961424@nixpkgs.nixlore.dev>
In-Reply-To: <88604@nixpkgs.nixlore.dev>
References: <88604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88604#issuecomment-632961424
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating this.

Can you mark the following Haskell packages as non-broken in pkgs/development/haskell-modules/configuration-hackage2nix.yaml around line 9900?  (All you need to do is remove these lines from that file)

- tensorflow
- tensorflow-core-ops
- tensorflow-logging
- tensorflow-ops
