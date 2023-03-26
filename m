From: "TristanCacqueray" <TristanCacqueray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring the Haskell documentation back into nixpkgs
Date: Sun, 26 Mar 2023 13:29:51 +0000
Message-ID: <121403.c1484097160@nixpkgs.nixlore.dev>
In-Reply-To: <121403@nixpkgs.nixlore.dev>
References: <121403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121403#issuecomment-1484097160
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there documentation about the extra package versions like `http2_4_0_0` and how they are managed: e.g. what's the process to get `http2_4_1_0`?

It seems like using such package in an override or extend may cause an infinite recursion with cabal2nix, so is there trick to make `callCabal2nix` uses a version unrelated from the current override?
