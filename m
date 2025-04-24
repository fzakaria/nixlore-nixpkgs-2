From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Thu, 24 Apr 2025 00:27:43 +0000
Message-ID: <154610.r2788967396@nixpkgs.nixlore.dev>
In-Reply-To: <154610@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#pullrequestreview-2788967396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please take a look at the latest commit at https://github.com/NuschtOS/nuschtpkgs/tree/backports-24.11/pkgs/servers/dns/knot-resolver_6

~We want to use knot-resolver 6.X.X for proper dnssec validation when doing forwards.~ I think my testing was flawed due to caching and that the Lua file was not loaded by default and I didn't test any of my settings...
