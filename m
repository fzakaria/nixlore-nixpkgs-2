From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix shell` doesn't provide completions
Date: Sun, 26 Feb 2023 23:22:28 +0000
Message-ID: <218489.c1445497537@nixpkgs.nixlore.dev>
In-Reply-To: <218489@nixpkgs.nixlore.dev>
References: <218489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218489#issuecomment-1445497537
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cabal-install` does ship completions:

```console
$ nix-build -A cabal-install
$ cat result/share/bash-completion/completions/cabal
...
```

Does running `nix shell nixpkgs#any-other-command` result in completions being available?  If not, this isn't a `cabal-install`-specific problem, but a larger Nix problem.

(I just tested locally, and neither `nix shell` nor `nix-shell` seemed to make completions available)
