From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.60.0 -> 1.60.1
Date: Thu, 16 Sep 2021 16:03:40 +0000
Message-ID: <138003.c921033081@nixpkgs.nixlore.dev>
In-Reply-To: <138003@nixpkgs.nixlore.dev>
References: <138003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138003#issuecomment-921033081
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out!
I don't understand this one however, the log say https://hydra.nixos.org/build/153218137/nixlog/1
```
hash mismatch in fixed-output derivation '/nix/store/4wlfdjg5z3hw9g74s4pwgyd65hcv61kz-VSCodium-linux-x64-1.60.1.tar.gz':
  wanted: sha256:1lzw3svnaf11g8g50w3plymy16rbb71lcag46y1q3xdh62jbq8nc
  got:    sha256:03z6wpzbvf046sl1mjvvcshy5czvr4bq2f3ajlr8bj39y9df93h9
```
and master has exactly that hash
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscodium.nix#L16
