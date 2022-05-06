From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.8.4 -> 1.8.9
Date: Fri, 06 May 2022 09:06:25 +0000
Message-ID: <171698.c1119409005@nixpkgs.nixlore.dev>
In-Reply-To: <171698@nixpkgs.nixlore.dev>
References: <171698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171698#issuecomment-1119409005
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> builtins.fetchurl is indeed not allowed. But there should be alternatives (doesn't just doing fetchurl not work for a file).

do elaborate?
EDIT: changed to just `fetchurl`, got this:
```
cannot read '/nix/store/9qlhxbjh1phdkmgj7cq526n0w16nnlr7-Cargo.lock', since path '/nix/store/dvdwk60xzn4r990rfrn83a9h1dn5dnjd-Cargo.lock.drv' is not valid, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/build-support/rust/import-cargo-lock.nix:33:10
```

that's all the bandwidth I have for this drive-by PR, the change works fine for me (keeping a private Nixpkgs fork is surprisingly easy!), so I'm hereby leaving it for some other ZerotierOne-on-NixOS user to sort out.
