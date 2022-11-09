From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: misc module changes
Date: Wed, 09 Nov 2022 15:41:20 +0000
Message-ID: <200319.c1308954488@nixpkgs.nixlore.dev>
In-Reply-To: <200319@nixpkgs.nixlore.dev>
References: <200319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200319#issuecomment-1308954488
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tbh, redis might be writing too much stuff to this config file that people sometimes don't want to persist.
this is _necessary_ for some usecases, but maybe it breaks others?

depending on your opinion on the matter, I'd be open to make this optional.
