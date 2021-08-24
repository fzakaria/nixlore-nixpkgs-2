From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build conferer from github
Date: Tue, 24 Aug 2021 22:51:45 +0000
Message-ID: <116456.c905027890@nixpkgs.nixlore.dev>
In-Reply-To: <116456@nixpkgs.nixlore.dev>
References: <116456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116456#issuecomment-905027890
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`callCabal2nix "conferer" "${../../haskell/conferer/conferer}/packages/conferer"` should also work as it makes nix import the root `conferer` directory into the nix store.

Feel free to reopen if none of these approaches work for you. We can't really support including files that are not part of `src` in a meaningful way.
