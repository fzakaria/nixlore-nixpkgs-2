From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: symfony-cli prefers host's PHP binaries over binaries installed by Nix
Date: Sat, 29 Apr 2023 07:19:09 +0000
Message-ID: <228735.c1528698625@nixpkgs.nixlore.dev>
In-Reply-To: <228735@nixpkgs.nixlore.dev>
References: <228735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228735#issuecomment-1528698625
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I have to remind that this is about `symfony serve` command. `symfony php` command does look to be honoring $PATH correctly.

Does this means that `symfony-cli` does not employ the same mechanism for locating `php` in the `symfony serve` and `symfony php` commands? which seems totally uncommon. It would be nice to have the confirmation from one of the maintainers (@fabpot ?)
