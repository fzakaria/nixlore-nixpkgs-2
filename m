From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: init at 0.8.0.0
Date: Sat, 05 Nov 2022 00:08:56 +0000
Message-ID: <199442.c1304350266@nixpkgs.nixlore.dev>
In-Reply-To: <199442@nixpkgs.nixlore.dev>
References: <199442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199442#issuecomment-1304350266
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested emanote, seems to work. The closure size is still enormous, but I guess that's generally the case with Haskell executables?

```
[nix-shell:~/wiki]$ nix path-info -S $(which emanote)
/nix/store/5x70pgpmbclxr4hg3npyr2lh8ml0blb8-emanote-0.8.0.0	5650489336
```
