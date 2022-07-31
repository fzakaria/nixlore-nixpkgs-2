From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Sun, 31 Jul 2022 20:09:13 +0000
Message-ID: <183613.c1200491195@nixpkgs.nixlore.dev>
In-Reply-To: <183613@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#issuecomment-1200491195
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why bind to `0.0.0.0` instead of `127.0.0.1`? This seems like a step back from a security point of view.

So one can open the port and access the website from another machine on the network.
If you look at most other hostable services with NixOS modules you will notice that they all also bind `0.0.0.0`.
