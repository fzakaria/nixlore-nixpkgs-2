From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: add debug versions
Date: Thu, 12 Nov 2020 00:53:18 +0000
Message-ID: <103287.c725750445@nixpkgs.nixlore.dev>
In-Reply-To: <103287@nixpkgs.nixlore.dev>
References: <103287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103287#issuecomment-725750445
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I need to enable something else on my end to enable the debug to show?

I'm using nix version `nix (Nix) 3.0pre20200829_f156513`

I can see that the derivation is built with `--enable-debug` and `separateDebugInfo` but when I try to build `.debug` like you did, this is what I get

```
❯ nix-build . -A postgresql.debug
error: --- AttrPathNotFound -------------------------------------------------------------------------------------------------------------------------- nix-build
attribute 'debug' in selection path 'postgresql.debug' not found
```
