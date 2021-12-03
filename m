From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using magic-wormhole gives "ZIP does not support timestamps before 1980"
Date: Fri, 03 Dec 2021 17:53:53 +0000
Message-ID: <147840.c985715553@nixpkgs.nixlore.dev>
In-Reply-To: <147840@nixpkgs.nixlore.dev>
References: <147840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147840#issuecomment-985715553
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix run github:nixos/nixpkgs/nixos-21.11#magic-wormhole -- send ~/.ssh
Building zipfile..
Sending directory (35.3 kB compressed) named '.ssh'
Wormhole code is: 14-retrospect-bookshelf
On the other computer, please run:

wormhole receive 14-retrospect-bookshelf
```

Can you run the same exact command?
