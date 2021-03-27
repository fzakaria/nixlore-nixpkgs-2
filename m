From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraforming: init at 0.18.0
Date: Sat, 27 Mar 2021 17:57:15 +0000
Message-ID: <117731.c808770252@nixpkgs.nixlore.dev>
In-Reply-To: <117731@nixpkgs.nixlore.dev>
References: <117731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117731#issuecomment-808770252
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing for me on Darwin 🤔 

```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/yl/.cache/nixpkgs-review/pr-117731-2/build.nix
error: getting attributes of path '/usr/lib/libSystem.B.dylib: No such file or directory
(use '--show-trace' to show detailed location information)

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/117731

1 package failed to build:
terraforming
```
