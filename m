From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Fri, 21 Jan 2022 14:05:05 +0000
Message-ID: <154046.c1018532916@nixpkgs.nixlore.dev>
In-Reply-To: <154046@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#issuecomment-1018532916
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using a checkout of this PR as the nixpkgs for my Haskell develpment environment on my MacBook, and it appears (to me at least) that it works flawlessly. I'd like it if this were merged as I currently have to avoid running `nix-collect-garbage` to avoid having to rebuild the (haskell) world for these `nix-shell`s
