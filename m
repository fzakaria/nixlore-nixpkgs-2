From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: unbreak
Date: Thu, 19 Nov 2020 16:14:18 +0000
Message-ID: <104273.c730480133@nixpkgs.nixlore.dev>
In-Reply-To: <104273@nixpkgs.nixlore.dev>
References: <104273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104273#issuecomment-730480133
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vaibhavsagar For future reference: You don‘t need to copy patches like that into nixpkgs. It normally suffices to use `pkgs.fetchpatch` and github offers various easy possibilities to get an url that returns a valid patch for a commit or pr. There are a lots of examples for this in the haskell configuration-*.nix files.
