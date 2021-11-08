From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: support Apple Silicon on head/9.2.1
Date: Mon, 08 Nov 2021 22:26:58 +0000
Message-ID: <136049.c963632275@nixpkgs.nixlore.dev>
In-Reply-To: <136049@nixpkgs.nixlore.dev>
References: <136049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136049#issuecomment-963632275
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it does not work for me (master b31c4628c244ef11b74d82edfd87b580a18b0f0b)

```
$ nix-shell -p haskell.compiler.ghc921
> ghc --version
Killed: 9
```
