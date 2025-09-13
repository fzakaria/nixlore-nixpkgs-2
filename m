From: "bugsbugsbux" <bugsbugsbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When booting old generation, nix-env --list-generations has wrong "current"
Date: Sat, 13 Sep 2025 13:53:49 +0000
Message-ID: <163936.c3288393662@nixpkgs.nixlore.dev>
In-Reply-To: <163936@nixpkgs.nixlore.dev>
References: <163936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163936#issuecomment-3288393662
X-GitHub-Login: bugsbugsbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please finally fix this! if i have a bad generation and boot from an old one, i cannot remove the bad generation because it claims i attempt to remove the "current" generation. then i have to `nixos-rebuild switch --rollback` at which point i myself have no idea anymore on which generation i actually am, and only now i can remove the bad generation!

while you're at it, how about you finally fix the boot-menu showing incorrect entries until you use `nixos-rebuild boot` after deleting generations? its very confusing and annoying to handle since one usually uses `nixos-rebuild switch`...
