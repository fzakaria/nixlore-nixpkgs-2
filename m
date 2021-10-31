From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: build reproducibly
Date: Sun, 31 Oct 2021 01:42:03 +0000
Message-ID: <142942.c955621098@nixpkgs.nixlore.dev>
In-Reply-To: <142942@nixpkgs.nixlore.dev>
References: <142942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142942#issuecomment-955621098
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else building on darwin x86_64, I get:

```
$ nix-hash --type sha256 /nix/store/k1dhb675snjnwy4jzc4xl4x275fxpzc6-perl-5.34.0
3d97f0fcea3ca3f077a42503d76d0fe0c30d3b75d55b9fc7196ec7928bd5adea
```
