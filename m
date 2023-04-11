From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: missing manpage and meta
Date: Tue, 11 Apr 2023 10:40:05 +0000
Message-ID: <225657.c1503090477@nixpkgs.nixlore.dev>
In-Reply-To: <225657@nixpkgs.nixlore.dev>
References: <225657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225657#issuecomment-1503090477
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easiest way to solve this would be to move `nixos/doc/manual/default.nix` to the main `pkgs` tree, then get nixos-option to copy the manpage from that. This also has the effect of `nixos-manpages` appearing in the package search and getting indexed by `nix-locate`
