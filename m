From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use sudo when whoami != root
Date: Fri, 17 Feb 2023 06:53:15 +0000
Message-ID: <216710.c1434175543@nixpkgs.nixlore.dev>
In-Reply-To: <216710@nixpkgs.nixlore.dev>
References: <216710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216710#issuecomment-1434175543
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair enough.

Although, that said, `nixos-rebuild switch/boot/test` requires quite a lot more permissions then just write access to `/nix/var/nix/profiles/system`.
