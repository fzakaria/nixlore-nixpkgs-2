From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Reexec when using flakes
Date: Sun, 16 Jan 2022 15:21:42 +0000
Message-ID: <153981.c1013895324@nixpkgs.nixlore.dev>
In-Reply-To: <153981@nixpkgs.nixlore.dev>
References: <153981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153981#issuecomment-1013895324
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To match the behaviour of non-flakes where the `nixos-rebuild` version of the system that will be built is used

I have a custom version of `nixos-rebuild` for my system https://github.com/Enzime/dotfiles-nix/blob/%F0%9F%94%A5/overlays/nixos-rebuild.nix

Also it made developing/debugging `nixos-rebuild` a lot faster than having to switch a generation
