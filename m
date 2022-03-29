From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tailscale: add openresolv to path
Date: Tue, 29 Mar 2022 20:08:56 +0000
Message-ID: <118742.c1082326650@nixpkgs.nixlore.dev>
In-Reply-To: <118742@nixpkgs.nixlore.dev>
References: <118742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118742#issuecomment-1082326650
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there's a nice way of specifying "include (e.g.) resolvectl in tailscale's $PATH, but only if resolved is enabled systemwide", then that would make our general heuristics work correctly.

Would this be fixed by https://github.com/NixOS/nixpkgs/pull/166308 (https://github.com/NixOS/nixpkgs/pull/166308/commits/3edb1413d02cbc629e13929969418c54f7b7f591)?
