From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: always restart service on failure
Date: Mon, 31 Aug 2020 19:29:11 +0000
Message-ID: <96769.c683984351@nixpkgs.nixlore.dev>
In-Reply-To: <96769@nixpkgs.nixlore.dev>
References: <96769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96769#issuecomment-683984351
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this @peterhoeg!

Without thinking this through too carefully is `"on-failure"` or something else more appropriate? I'm thinking about the possibility of an invalid configuration file, etc... On that note doesn't `php-fpm` have the ability to validate its configuration file? Maybe that would help as well.

Just pondering aloud.
