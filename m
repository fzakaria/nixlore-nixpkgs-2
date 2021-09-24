From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: do not allow underscores in hostname
Date: Fri, 24 Sep 2021 23:48:20 +0000
Message-ID: <138978.c926972742@nixpkgs.nixlore.dev>
In-Reply-To: <138978@nixpkgs.nixlore.dev>
References: <138978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138978#issuecomment-926972742
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build nixos/tests/ipv6.nix
error: A definition for option `networking.hostName' is not of type `string matching the pattern ^$|^[[:alnum:]]([[:alnum:]-]{0,61}[[:alnum:]])?$'. Definition values:
       - In `<unknown-file>': "client_defaults"
(use '--show-trace' to show detailed location information)
```
