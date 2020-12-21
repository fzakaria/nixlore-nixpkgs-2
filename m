From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 21 Dec 2020 02:19:13 +0000
Message-ID: <107268.c748719813@nixpkgs.nixlore.dev>
In-Reply-To: <107268@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#issuecomment-748719813
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer: Sure, will do.

I'm not totally sure how to reproduce the ofborg failure locally. First attempts to move the external sources into a single 'srcs' are failing with 
```
error: cannot coerce a set to a string, at /home/mcgibbon/projects/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:111:5
(use '--show-trace' to show detailed location information)
```

so i'll try to fix that.
