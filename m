From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Sat, 18 Jul 2020 20:11:16 +0000
Message-ID: <93365.c660535775@nixpkgs.nixlore.dev>
In-Reply-To: <93365@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#issuecomment-660535775
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 can you let me know what's the best way to test a derivation in nixpkg in a pure shell?
I have tried the following but it's tedious to remember all the phases to type manually
```
nix-shell -E 'with import <nixpkgs> {}; callPackage ./pkgs/applications/editors/spacevim {}' --pure
```
