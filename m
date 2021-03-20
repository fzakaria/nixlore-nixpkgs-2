From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.niv: Try to fix build
Date: Sat, 20 Mar 2021 11:22:30 +0000
Message-ID: <117023.c803293646@nixpkgs.nixlore.dev>
In-Reply-To: <117023@nixpkgs.nixlore.dev>
References: <117023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117023#issuecomment-803293646
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, it builds `optparse-applicative` 0.15, but when configuring:

```
Dependency optparse-applicative -any: using optparse-applicative-0.16.1.0
```

I can imagine this is an issue with propagation where some dependency of `niv` propagates the newer optparse-applicative version.
