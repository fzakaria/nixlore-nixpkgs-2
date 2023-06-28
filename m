From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: unstable-2023-05-19 -> unstable-2023-06-26
Date: Wed, 28 Jun 2023 09:26:15 +0000
Message-ID: <240285.c1611072841@nixpkgs.nixlore.dev>
In-Reply-To: <240285@nixpkgs.nixlore.dev>
References: <240285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240285#issuecomment-1611072841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe as a symlink to `/run/searx/limiter.toml` which is then written by `searx-init.service`?

or just use ``environment.etc``.

When we touch the module we should probably also add an option to enable redis and fix the uwsgiConfig for searxng.
