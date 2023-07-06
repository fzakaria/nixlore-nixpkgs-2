From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Thu, 06 Jul 2023 18:02:05 +0000
Message-ID: <241690.c1624104431@nixpkgs.nixlore.dev>
In-Reply-To: <241690@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#issuecomment-1624104431
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I did add two imports because they would be technically necessary if you were to cherry pick modules and evaluate them separately. All of the links are also in the top comment though, so that's the more useful place to look. I've only linked the relevant modules, but all are reachable in 2 hops when going via `nix.nix`.
