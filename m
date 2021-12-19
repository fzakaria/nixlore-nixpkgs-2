From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: unset _LIBCPP_USE_AVAILABILITY_APPLE
Date: Sun, 19 Dec 2021 13:06:17 +0000
Message-ID: <151151.c997388867@nixpkgs.nixlore.dev>
In-Reply-To: <151151@nixpkgs.nixlore.dev>
References: <151151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151151#issuecomment-997388867
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely sure how it's related but I get:

```
builder for '/nix/store/sfjsywkwvyfhc4dbvmm3fwllajl1l7c3-automake-1.16.5.drv' failed with exit code 2; last 10 log lines:
    GEN      doc/aclocal.1
    GEN      lib/Automake/Config.pm
    GEN      runtest
    GEN      t/ax/cc-no-c-o
    GEN      t/ax/shell-no-trail-bslash
    GEN      t/ax/test-defs.sh
    GEN      doc/automake-1.16.1
  help2man: can't get `--help' info from automake-1.16
  Try `--no-discard-stderr' if option outputs to stderr
  make: *** [Makefile:3743: doc/automake-1.16.1] Error 127
```

on macos 10.15. This is from a `nixpkgs-review` started approx 24h ago when `staging-next` head was 2add1758ab174da8f1244df02226827037210b02
