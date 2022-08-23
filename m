From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Tue, 23 Aug 2022 03:42:21 +0000
Message-ID: <182889.c1223494855@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1223494855
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Single user. No other nix process running.

Maybe when you tried you were downloading the `go-modules` derivation from the cache?

```
$ nix-build -A hakrawler --check
...
copying path '/nix/store/y9ff9b27qws7qmradwaxqsxv2cbrh10a-hakrawler-2.1-go-modules' from 'https://cache.nixos.org'...
...
```
