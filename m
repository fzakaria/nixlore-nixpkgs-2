From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt514.qtbase build broken on darwin
Date: Wed, 12 Aug 2020 07:26:40 +0000
Message-ID: <95199.c672686717@nixpkgs.nixlore.dev>
In-Reply-To: <95199@nixpkgs.nixlore.dev>
References: <95199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95199#issuecomment-672686717
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect we could keep darwin default at 5.12 for now.  We even still have an outdated comment about an earlier case
```nix
  # TODO bump to 5.12 on darwin once it's not broken
```
