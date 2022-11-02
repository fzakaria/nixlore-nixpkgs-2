From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use acme locations only on port 80
Date: Wed, 02 Nov 2022 08:57:35 +0000
Message-ID: <199033.c1299880390@nixpkgs.nixlore.dev>
In-Reply-To: <199033@nixpkgs.nixlore.dev>
References: <199033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199033#issuecomment-1299880390
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair I'm not against adding the assertion, but I think a better test would be to check that `defaultListen` has at least one address with port 80.

I'd really like to wait for a second opinion from @NixOS/acme though since I still don't understand how HTTP-01 works.
