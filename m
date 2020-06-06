From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyaml: init at 6.2.5-1, update almost all luarocks generated packages
Date: Sat, 06 Jun 2020 13:41:19 +0000
Message-ID: <89632.c640063075@nixpkgs.nixlore.dev>
In-Reply-To: <89632@nixpkgs.nixlore.dev>
References: <89632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89632#issuecomment-640063075
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I've checked this pull request with: `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 89632"` all dependencies should build fine (at least on x86_64).
But I didn't updated luv, I saw @doronbehar is working on this in #80528
Additionally I've removed pulseaudio from the lua-packages.nix as you requested.

In my opinion this is safe to merge.
