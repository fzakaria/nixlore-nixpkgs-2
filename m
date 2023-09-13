From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] flutter: 3.10.5 -> 3.13.0
Date: Wed, 13 Sep 2023 17:23:59 +0000
Message-ID: <251409.c1718030713@nixpkgs.nixlore.dev>
In-Reply-To: <251409@nixpkgs.nixlore.dev>
References: <251409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251409#issuecomment-1718030713
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilice 

```console
$ nix shell github:nixos/nixpkgs/master#flutter
error: hash mismatch in fixed-output derivation '/nix/store/aqnrbn2jmblh0z4h7zv645hkqw4n1i6n-source.drv':
         specified: sha256-sAWnd09mbcRLP0WjSjjWF7+WQ7LP3tWsq5Kqw8e4APg=
            got:    sha256-EzZOWU/yFQJLjX8ukwhUrWs6Vj4QJ5oVQc5KDC66dTc=
error: 1 dependencies of derivation '/nix/store/xs2azqqkg6b5kfbcqh0r53zhgvq2lsmc-dart-3.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/105wsij333z0pwqk4qrarq9rssbvzcps-flutter-3.13.0-unwrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w1ajvvdz9dqms138i9b3f6i8c8plf6zr-flutter-wrapped-sdk-links.drv' failed to build
```

Fixed by https://github.com/NixOS/nixpkgs/pull/254994
