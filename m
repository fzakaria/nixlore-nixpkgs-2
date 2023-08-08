From: "dritter" <dritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] josm: add update script
Date: Tue, 08 Aug 2023 07:19:28 +0000
Message-ID: <246258.c1669044754@nixpkgs.nixlore.dev>
In-Reply-To: <246258@nixpkgs.nixlore.dev>
References: <246258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246258#issuecomment-1669044754
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw. this may be obsolete if we could use [nix-update](https://github.com/Mic92/nix-update) for this (fails currently):
```
nix-update josm --url https://github.com/JOSM/josm
```

This fails currently, probably because of some known [limitations](https://github.com/Mic92/nix-update#known-bugs) we ran into. I'll try to figure out what that is in the future and - once resolved that issues - close this PR.
