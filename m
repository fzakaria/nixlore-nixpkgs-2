From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: Fix building on hydra and reenable
Date: Sat, 21 Nov 2020 15:24:09 +0000
Message-ID: <104503.c731593569@nixpkgs.nixlore.dev>
In-Reply-To: <104503@nixpkgs.nixlore.dev>
References: <104503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104503#issuecomment-731593569
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk You said in https://github.com/NixOS/nixpkgs/pull/103740#issuecomment-731416898, that `haskell.packages.ghc883.cachix` builds for you. Though are you sure about that? On current master this fails with a failure to build `repline 0.4.0.0` for me.

I might be confusing something there …
Will look into it further.
