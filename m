From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: install info files serially
Date: Tue, 13 Jun 2023 12:10:17 +0000
Message-ID: <229898.c1589179355@nixpkgs.nixlore.dev>
In-Reply-To: <229898@nixpkgs.nixlore.dev>
References: <229898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229898#issuecomment-1589179355
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make-4.4` is expected to behave like that. The problem is that `gcc` in `nixpkgs` does not use `gnumake` from `nixpkgs`:

```
$ nix develop -f. gcc.cc
$ make --version
GNU Make 4.2.1
```
