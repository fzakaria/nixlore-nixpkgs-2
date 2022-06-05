From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Umami
Date: Sun, 05 Jun 2022 23:44:24 +0000
Message-ID: <172063.c1146908335@nixpkgs.nixlore.dev>
In-Reply-To: <172063@nixpkgs.nixlore.dev>
References: <172063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172063#issuecomment-1146908335
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elikoga/nixpkgs/tree/umami https://github.com/NixOS/nixpkgs/compare/master...elikoga:umami

Has a initial non-working umami thing

It doesn't build because Umami does some internet requests at build time: https://github.com/mikecao/umami/blob/master/scripts/build-geo.js

And I don't really wanna patch Umami right now or open an upstream issue

Hope this helps though
