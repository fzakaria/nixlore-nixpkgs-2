From: "JoNilsson" <JoNilsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Comment in default configuration.nix uses "nix search" incorrectly
Date: Sun, 24 Sep 2023 19:48:19 +0000
Message-ID: <221340.c1732654362@nixpkgs.nixlore.dev>
In-Reply-To: <221340@nixpkgs.nixlore.dev>
References: <221340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221340#issuecomment-1732654362
X-GitHub-Login: JoNilsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timgott 
Yep..  it's wholly confusing..  but through persistent trial and error i found the way,

```sh
$  nix search nixpkgs wget --extra-experimental-features flakes --extra-experimental-features nix-command
```

_edit:_  I should have mentioned that i'm working on `aarch64-linux` (pi 4b) and using the 23.* sdCard .img
