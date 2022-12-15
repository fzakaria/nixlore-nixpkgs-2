From: "charlycoste" <charlycoste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add missing compilation flags
Date: Thu, 15 Dec 2022 08:17:55 +0000
Message-ID: <206149.c1352704336@nixpkgs.nixlore.dev>
In-Reply-To: <206149@nixpkgs.nixlore.dev>
References: <206149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206149#issuecomment-1352704336
X-GitHub-Login: charlycoste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for this!

You are welcome.

> Question, do you think it would be possible to use go realaser and have reproducible builds ?

I would not bet it. I don’t think it’s a kind of software with reproducibility in mind. But the truth is I can’t tell because I never used it. Anyway, I would prefer relying on nixpkgs’ `buildGoModule` as you already did and [as suggested in the documentation](https://nixos.org/manual/nixpkgs/stable/#sec-language-go)
