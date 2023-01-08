From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glaxnimate
Date: Sun, 08 Jan 2023 11:01:22 +0000
Message-ID: <208707.c1374802438@nixpkgs.nixlore.dev>
In-Reply-To: <208707@nixpkgs.nixlore.dev>
References: <208707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208707#issuecomment-1374802438
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for adding `glaxnimate`. It looks like a sane program that can be packaged without headaches.

It's weird that `qtwebkit` is pulled in here. `qtwebkit` is insecure afaik and shouldn't be used anymore. See https://github.com/NixOS/nixpkgs/issues/53079. And it seems to me that `glaxnimate`  doesn't need `qtwebkit`, so it's added as a transitive dependency somehow.
