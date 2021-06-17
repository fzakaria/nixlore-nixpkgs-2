From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] apacheHttpd: 2.4.46 -> 2.4.48
Date: Thu, 17 Jun 2021 12:54:25 +0000
Message-ID: <127142.r686269427@nixpkgs.nixlore.dev>
In-Reply-To: <127142@nixpkgs.nixlore.dev>
References: <127142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127142#pullrequestreview-686269427
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build -L github:mohe2015/nixpkgs/backport-126422-to-release-20.09#nixosTests.acme
nix build -L github:mohe2015/nixpkgs/backport-126422-to-release-20.09#nixosTests.php.httpd
nix build -L github:mohe2015/nixpkgs/backport-126422-to-release-20.09#nixosTests.php.pcre
nix build -L github:mohe2015/nixpkgs/backport-126422-to-release-20.09#nixosTests.wordpress
```
so approve my own PR ;-)
