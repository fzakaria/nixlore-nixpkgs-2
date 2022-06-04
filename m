From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: miniflare
Date: Sat, 04 Jun 2022 20:02:29 +0000
Message-ID: <176235.c1146677532@nixpkgs.nixlore.dev>
In-Reply-To: <176235@nixpkgs.nixlore.dev>
References: <176235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176235#issuecomment-1146677532
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to add the package to nixpkgs, and I'm not finding a good way to do this. miniflare requires at least Node.js 16.7.0, and with the standard nodePackages build being 14.1 or so.

I can mark it as broken before 16.7.0, but I still can't build the package for nodejs_latest before or after as npm 18.3.0 just says "this package-lock.json is too old", and so just tries to make its own.
