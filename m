From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: symfony-cli prefers host's PHP binaries over binaries installed by Nix
Date: Fri, 28 Apr 2023 21:25:07 +0000
Message-ID: <228735.c1528110970@nixpkgs.nixlore.dev>
In-Reply-To: <228735@nixpkgs.nixlore.dev>
References: <228735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228735#issuecomment-1528110970
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, but this is what they use for discovery of php versions https://github.com/symfony-cli/phpstore. I've not dig depeer than having a brief looks though. And I have to remind that this is about `symfony serve` command. `symfony php` command does look to be honoring $PATH correctly.
