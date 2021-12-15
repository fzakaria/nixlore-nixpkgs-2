From: "debarshiray" <debarshiray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Toolbox
Date: Wed, 15 Dec 2021 03:41:41 +0000
Message-ID: <96115.c994263218@nixpkgs.nixlore.dev>
In-Reply-To: <96115@nixpkgs.nixlore.dev>
References: <96115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96115#issuecomment-994263218
X-GitHub-Login: debarshiray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @debarshiray after the container creation, it's possible to change the bind
> mounts and ports? Is there a file to edit?

There's no support for doing it easily through a Toolbx-specific configuration file at the moment.

However, you can script something through one of the shell start-up scripts.
