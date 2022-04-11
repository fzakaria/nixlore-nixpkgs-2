From: "johanjanssens" <johanjanssens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Mon, 11 Apr 2022 22:35:02 +0000
Message-ID: <168149.c1095656704@nixpkgs.nixlore.dev>
In-Reply-To: <168149@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#issuecomment-1095656704
X-GitHub-Login: johanjanssens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Happy to clarify. Openswoole works on PHP7.4, 8.0 and 8.1. It's direct fork of https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/php-packages/swoole which is already included in Nix. 

It seems the build is failing due to an issue with the test scripts, not familiar with these. I have informed the Openswoole dev team, and will get back to you asap.
