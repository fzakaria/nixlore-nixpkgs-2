From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.dhall-lsp-server: Apply patch relaxing lens bound
Date: Tue, 31 Oct 2023 04:34:09 +0000
Message-ID: <258822.c1786432053@nixpkgs.nixlore.dev>
In-Reply-To: <258822@nixpkgs.nixlore.dev>
References: <258822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258822#issuecomment-1786432053
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dalpd Hey, sorry for not getting to this for a while.

Would you be able to rebase this on the current `haskell-updates` branch and make sure it is still correctly compiling?

Also, if you'd really like to make sure that `dhall-lsp-server` continues to work, it'd be great if you could add yourself as a maintainer.  That way you'd get pinged if it ever starts breaking again:

https://github.com/NixOS/nixpkgs/blob/04ba740f89b23001077df136c216a885371533ad/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml#L148-L169
