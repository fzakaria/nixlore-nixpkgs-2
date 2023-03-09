From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/binfmt: fix extension for Windows binaries
Date: Thu, 09 Mar 2023 06:56:12 +0000
Message-ID: <220278.c1461422896@nixpkgs.nixlore.dev>
In-Reply-To: <220278@nixpkgs.nixlore.dev>
References: <220278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220278#issuecomment-1461422896
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be a better idea to match on PE magic anyway.

What ships with Wine seems to simply match 'MZ' from offset 0. I'm not sure if it's any better than matching on extension.

There doesn't seem to be much rigorous PE magic and an accompanying mask documented online. If you'd like to contribute such magic + offset for PE binaries, I'd be happy to update this PR.
