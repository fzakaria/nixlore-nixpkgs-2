From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Fri, 07 Jul 2023 08:29:53 +0000
Message-ID: <241690.c1625032768@nixpkgs.nixlore.dev>
In-Reply-To: <241690@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#issuecomment-1625032768
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-remote-build` to -> `nix-machines`

Let's just remove it at some point. I don't think we have a winning name for this anyway, as `machines` isn't very informative, and the options don't suggest a great alternative either.
