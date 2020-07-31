From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use args ? attr for passthru (closes #94246)
Date: Fri, 31 Jul 2020 08:30:16 +0000
Message-ID: <94251.c667003586@nixpkgs.nixlore.dev>
In-Reply-To: <94251@nixpkgs.nixlore.dev>
References: <94251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94251#issuecomment-667003586
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a nice and reasonable change, but my nix foo is too weak to be sure about this.
Would be really good to know if e.g. cabal2nix makes assumptions about this. Even if we can build everything in nixpkgs with this, we could still break some downstream uses. (but maybe we should then)
