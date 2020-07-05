From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 05 Jul 2020 18:46:00 +0000
Message-ID: <92106.r442697976@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#pullrequestreview-442697976
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great work @ju1m, you've almost completed an item from my TODO list. I tried to test your changes with `nixos-rebuild` on my personal system and I hit this error:

```
building Nix...
building the system configuration...
error: The option `services.transmission.port' is used but not defined.
(use '--show-trace' to show detailed location information)
```
