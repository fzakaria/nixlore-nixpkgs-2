From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User management: passwordFile does not work as advertised on current stable NixOS
Date: Wed, 01 Dec 2021 17:38:47 +0000
Message-ID: <148044.c983874293@nixpkgs.nixlore.dev>
In-Reply-To: <148044@nixpkgs.nixlore.dev>
References: <148044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148044#issuecomment-983874293
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting the description of the [`passwordFile`](https://search.nixos.org/options?channel=21.11&show=users.users.%3Cname%3E.passwordFile&from=0&size=50&sort=relevance&type=packages&query=passwordFile) option:

> The password file is read on each system activation.

And system activation happens when you `nixos-install`, `nixos-rebuild` _and_ when you boot the machine.
