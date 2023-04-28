From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: 5.5.2 -> 5.5.4
Date: Fri, 28 Apr 2023 21:19:14 +0000
Message-ID: <228766.c1528106363@nixpkgs.nixlore.dev>
In-Reply-To: <228766@nixpkgs.nixlore.dev>
References: <228766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228766#issuecomment-1528106363
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the scenario I've described in https://github.com/NixOS/nixpkgs/issues/228735:
1. You are comparing behavior between no php installed and nix php installed. What I've reported is behaviour occuring when 2 php versions are installed, one by host and another by Nix
2. You are using `symfony php` command, while I use `symfony serve`

https://user-images.githubusercontent.com/496233/235255915-3c6643a0-ac16-4609-b44c-9fcf765a3d08.png

You can see above that even though `symfony php -v` reports correctly PHP version from $PATH (Nix installed PHP 8.2), `symfony serve` is using host's version (PHP 7.4). I'm also showing above that removing ~/.symfony5 folder doesn't have an effect
