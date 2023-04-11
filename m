From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix build on darwin
Date: Tue, 11 Apr 2023 15:32:04 +0000
Message-ID: <225708.c1503621824@nixpkgs.nixlore.dev>
In-Reply-To: <225708@nixpkgs.nixlore.dev>
References: <225708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225708#issuecomment-1503621824
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/9bc6jkbfyl8ifivw0ibklsb4lbn1a5ii-playwright-browsers-base.drv':
         specified: sha256-TzprR95KHYBu9SruI4BgwCaqI7KKe3HuzgCO1A5YFiM=
            got:    sha256-XxXBA5pPKmhoi0wwMSiohVCPCOCcOggPMQeaYtmzVz0=
error: 1 dependencies of derivation '/nix/store/kaf2f2nawmbp4j9x03h22w6x0m1cn4wn-playwright-browsers-1.27.1.drv' failed to build
```

Looks like the output isn't reproducible? Maybe `outputHash` is too strong?
