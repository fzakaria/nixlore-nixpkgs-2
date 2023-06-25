From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: 1.4.1 -> 1.5.0
Date: Sun, 25 Jun 2023 12:33:52 +0000
Message-ID: <238457.c1606067318@nixpkgs.nixlore.dev>
In-Reply-To: <238457@nixpkgs.nixlore.dev>
References: <238457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238457#issuecomment-1606067318
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this repeated many times followed by a crash:

```
ERROR: Missing font kerning: fonts\24-00.bin
ERROR: Error
Failed to open file:
fonts\grayui.trn

Couldn't open /nix/store/szmaj1vv8snmlqzks30c1mn0ph1q31wa-devilutionx-1.5.0/bin/assets/fonts/grayui.trn
ERROR: Error
Failed to open file:
ui_art\diablo.pal
```

I thought the `mpq` we build contains these resources... :thinking:
