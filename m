From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: add globalConfig option
Date: Thu, 06 Jan 2022 16:46:11 +0000
Message-ID: <153729.c1006739773@nixpkgs.nixlore.dev>
In-Reply-To: <153729@nixpkgs.nixlore.dev>
References: <153729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153729#issuecomment-1006739773
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure. What would be the best way to test the PR? I'm pretty new when it comes to Nix.

See https://discourse.nixos.org/t/how-to-test-changes-to-a-nixos-module/2650 for some discussion on how.

Personally I like to use [`disabledModules`](https://nixos.org/manual/nixos/stable/index.html#sec-replace-modules) or nixos containers instead, but that is mostly because I run the stable channel.

Let me know if you still need a hand after poking through those links. Thanks!
