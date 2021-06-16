From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] apacheHttpd: 2.4.47 -> 2.4.48
Date: Wed, 16 Jun 2021 22:29:20 +0000
Message-ID: <126553.r685718194@nixpkgs.nixlore.dev>
In-Reply-To: <126553@nixpkgs.nixlore.dev>
References: <126553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126553#pullrequestreview-685718194
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
nix run nixpkgs#nixpkgs-review -- pr 126553
nix build -L .#nixosTests.acme # with 9e46bcbde8ecdee17bfc6da0e81e46d5c4780ae6 (test fix) backported
nix build -L github:NixOS/nixpkgs/backport-126422-to-release-21.05#nixosTests.php.httpd
nix build -L github:NixOS/nixpkgs/backport-126422-to-release-21.05#nixosTests.php.pcre
nix build -L github:NixOS/nixpkgs/backport-126422-to-release-21.05#nixosTests.wordpress
```
Edit: Test would need https://github.com/NixOS/nixpkgs/pull/127141 afaict

Reviewed-by: mohe2015 <mohe2015@users.noreply.github.com>
