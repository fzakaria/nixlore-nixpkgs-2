From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 08:06:29 +0000
Message-ID: <115016.c790412485@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-790412485
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried the following, but it results in the tests not finding aiohttp_cors.

No idea why it doesn't work.
Another suggestion: add an argument `doCheck` to the expression, so that we can just use `override`. You pick what you prefer.
