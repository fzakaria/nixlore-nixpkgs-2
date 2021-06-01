From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nyxt: fix on darwin
Date: Tue, 01 Jun 2021 05:39:08 +0000
Message-ID: <125113.c851828003@nixpkgs.nixlore.dev>
In-Reply-To: <125113@nixpkgs.nixlore.dev>
References: <125113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125113#issuecomment-851828003
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried on my machine and I get another failure
```
/nix/store/sv61k1l9fapkn1dzlvclqjl5i1sbhfyw-stdenv-darwin/setup: line 1397: /nix/store/vbyx1hhgfai7jb39l6jhvdj5zimkjzhy-gnumake-4.3/bin/make: Argument list too long
```

I'm going to try again enabling debug, to see if I get more info
