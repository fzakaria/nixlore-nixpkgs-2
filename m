From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Tue, 12 Apr 2022 10:33:16 +0000
Message-ID: <168149.c1096546980@nixpkgs.nixlore.dev>
In-Reply-To: <168149@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#issuecomment-1096546980
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Openswoole works on PHP7.4, 8.0 and 8.1. It's direct fork of https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/php-packages/swoole which is already included in Nix.

I'm well aware of this bit, it was part of the description of the package. I see the point of having this package, I'm not against it. I just don't see the point of merging a package that doesn't build and won't work :wink: 
 
> It seems the build is failing due to an issue with the test scripts, not familiar with these. I have informed the Openswoole dev team, and will get back to you asap.

It may be that something is using networking in the tests, those tests would have to be skipped since they can never work inside of the sandbox. This is why I asked if it had been tested without sandboxing enabled.
