From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: add listenAddress
Date: Thu, 28 Jul 2022 12:44:11 +0000
Message-ID: <169458.c1198091980@nixpkgs.nixlore.dev>
In-Reply-To: <169458@nixpkgs.nixlore.dev>
References: <169458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169458#issuecomment-1198091980
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a use case of having PostgreSQL listen only on a specific interface. Currently I do it this way:

```nix
services.postgresql.settings.listen_addresses = lib.mkForce "...";
```
