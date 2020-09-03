From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.catalogue: fix expression
Date: Thu, 03 Sep 2020 21:57:53 +0000
Message-ID: <97050.c686784893@nixpkgs.nixlore.dev>
In-Reply-To: <97050@nixpkgs.nixlore.dev>
References: <97050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97050#issuecomment-686784893
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't really do `nixpkgs-review`.... because it's broken until this gets merged, but:
```
[14:53:13] jon@nixos ~/projects/nixpkgs (fix-staging-catalogue)
$ nix build -f . --keep-going python3Packages.catalogue python37Packages.catalogue
[39 built, 3 copied (83.4 MiB), 16.2 MiB DL]
```
