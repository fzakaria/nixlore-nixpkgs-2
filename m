From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: unbreak on aarch64-darwin
Date: Thu, 21 Jul 2022 14:29:34 +0000
Message-ID: <181924.c1191556834@nixpkgs.nixlore.dev>
In-Reply-To: <181924@nixpkgs.nixlore.dev>
References: <181924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181924#issuecomment-1191556834
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Black depends on two packages (aiohttp and uvloop) which depend on pyopenssl for their check phases.

- https://github.com/NixOS/nixpkgs/pull/176153
- https://github.com/NixOS/nixpkgs/pull/182399 fixes aiohttp

these PRs make black available on M1, no need to remove gunicorn from black's dependencies
