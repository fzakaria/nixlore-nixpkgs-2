From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] openssl_1_1: apply patch for CVE-2023-4807
Date: Sat, 09 Sep 2023 08:13:07 +0000
Message-ID: <254185.c1712453922@nixpkgs.nixlore.dev>
In-Reply-To: <254185@nixpkgs.nixlore.dev>
References: <254185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254185#issuecomment-1712453922
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg isn't doing much useful here, so I've confirmed that the backport builds fine:

```
$ NIXPKGS_ALLOW_INSECURE=1 nix build --impure github:nixos/nixpkgs/backport-254106-to-release-23.05#openssl_1_1
```
