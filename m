From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Wed, 11 Nov 2020 18:03:52 +0000
Message-ID: <102662.c725575008@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-725575008
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the new evaluation https://hydra.nixos.org/eval/1626149
This will have an increased timeout for ghc on darwin, assuming Hydra picks up such settings when the drv is all-new.
I hate having to intentionally mass-rebuild, but my other options were exhausted.
