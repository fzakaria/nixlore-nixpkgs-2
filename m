From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: fix sha256 on linux
Date: Thu, 16 Sep 2021 16:54:06 +0000
Message-ID: <138161.c921069521@nixpkgs.nixlore.dev>
In-Reply-To: <138161@nixpkgs.nixlore.dev>
References: <138161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138161#issuecomment-921069521
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just hit this issue:
```
hash mismatch in fixed-output derivation '/nix/store/4wlfdjg5z3hw9g74s4pwgyd65hcv61kz-VSCodium-linux-x64-1.60.1.tar.gz':
  wanted: sha256:1lzw3svnaf11g8g50w3plymy16rbb71lcag46y1q3xdh62jbq8nc
  got:    sha256:03z6wpzbvf046sl1mjvvcshy5czvr4bq2f3ajlr8bj39y9df93h9
```
