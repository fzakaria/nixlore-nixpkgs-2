From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "texinfo: patch cross-build in non-interactive build mode"
Date: Sat, 05 Sep 2020 12:19:31 +0000
Message-ID: <97218.c687602963@nixpkgs.nixlore.dev>
In-Reply-To: <97218@nixpkgs.nixlore.dev>
References: <97218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97218#issuecomment-687602963
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs testing. cc @NixOS/darwin-maintainers 
```
$ nix build -f https://github.com/FRidh/nixpkgs/archive/texinfo.tar.gz texinfo
```
or
```
$ nix-review pr 97218
```
(but good luck with that one)
