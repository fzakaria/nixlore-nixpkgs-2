From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 30 Dec 2021 16:08:42 +0000
Message-ID: <152733.c1003091498@nixpkgs.nixlore.dev>
In-Reply-To: <152733@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#issuecomment-1003091498
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, it builds and works fine for me:
```
 > $(nix-build --no-out-link -A pkgs.soundconverter)/bin/soundconverter --help
Usage: .soundconverter-wrapped [options]

Options:
  -h, --help            show this help message and exit
...
```
How does that happen if we are using the same commit with the same version of `nixpkgs`.
