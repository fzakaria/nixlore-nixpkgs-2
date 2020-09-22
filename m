From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{segments,clldutils,csvw}: init
Date: Tue, 22 Sep 2020 04:32:40 +0000
Message-ID: <98297.c696502907@nixpkgs.nixlore.dev>
In-Reply-To: <98297@nixpkgs.nixlore.dev>
References: <98297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98297#issuecomment-696502907
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the checksums seems wrong:

```
hash mismatch in fixed-output derivation '/nix/store/z6sjq2icxw2rf0g2iw34q5qkzyi4qdr9-source':
  wanted: sha256-qeKjcW6SK0c5bmhXuUEHm/62h8UbD0TFiKbBPhVL0Cg=
  got:    sha256-rfnWempSe0V+V7g9tCN640nzEPaYwyPMmzDFtKPOXVU=
```
