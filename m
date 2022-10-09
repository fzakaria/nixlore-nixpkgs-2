From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: 3.6 -> 3.7 and other stuff
Date: Sun, 09 Oct 2022 16:50:43 +0000
Message-ID: <195239.c1272582563@nixpkgs.nixlore.dev>
In-Reply-To: <195239@nixpkgs.nixlore.dev>
References: <195239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195239#issuecomment-1272582563
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on Darwin seems due to https://github.com/php/php-src/issues/8533. Let's just disable PHP on Darwin.
