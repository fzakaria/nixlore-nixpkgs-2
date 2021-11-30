From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using magic-wormhole gives "ZIP does not support timestamps before 1980"
Date: Tue, 30 Nov 2021 18:32:04 +0000
Message-ID: <147840.c982906992@nixpkgs.nixlore.dev>
In-Reply-To: <147840@nixpkgs.nixlore.dev>
References: <147840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147840#issuecomment-982906992
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto which version of nixpkgs are you running the program from?

Running this from master, I can't repro:

```
❯ nix run github:nixos/nixpkgs#magic-wormhole -- send ~/foo.json 
Sending 892 Bytes file named 'foo.json'
Wormhole code is: 95-fascinate-apple
On the other computer, please run:

wormhole receive 95-fascinate-apple
```
