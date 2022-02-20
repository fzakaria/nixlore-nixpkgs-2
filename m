From: "Chobbes" <Chobbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.git-annex: Add shellPath for the git-annex-shell.
Date: Sun, 20 Feb 2022 15:02:40 +0000
Message-ID: <161002.c1046256864@nixpkgs.nixlore.dev>
In-Reply-To: <161002@nixpkgs.nixlore.dev>
References: <161002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161002#issuecomment-1046256864
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what you want me to do. I have tested that it still builds in master, and that I can set the shell appropriately for a user. In the version based off of `haskell-updates` the attribute is set:

```
nix-repl> outputs.legacyPackages.x86_64-linux.haskellPackages.git-annex.passthru.shellPath
"/bin/git-annex-shell"
```

I don't really know anything about the migration to ghc-9.0.2, so I'm not really interested in fixing that up (though, if somebody wants to point me in the right direction I might look into it in the future --- but probably not soon, unless this will be a quick fix).

Should I set this branch to be based on `master` again? Will that get the changes merged sooner?
