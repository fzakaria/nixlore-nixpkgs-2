From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell-language-server 9.4.2 GHC ABIs don't match!
Date: Sun, 06 Nov 2022 22:05:42 +0000
Message-ID: <199834.c1304906272@nixpkgs.nixlore.dev>
In-Reply-To: <199834@nixpkgs.nixlore.dev>
References: <199834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199834#issuecomment-1304906272
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this. The problem is that somehow there are two hashes for Cabal-syntax in the build environment. I need to investigate what’s causing this.
