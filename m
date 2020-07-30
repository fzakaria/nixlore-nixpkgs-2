From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix #91570 cassandra driver
Date: Thu, 30 Jul 2020 21:49:39 +0000
Message-ID: <91662.c666727467@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662#issuecomment-666727467
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion looks like it is missing /etc/protocol. You can use this trick: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/python-engineio/default.nix#L41

at this error message might cause it:

```
error: protocol not found
```
