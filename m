From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell runs old version
Date: Thu, 01 Sep 2022 12:00:03 +0000
Message-ID: <189221.c1234180402@nixpkgs.nixlore.dev>
In-Reply-To: <189221@nixpkgs.nixlore.dev>
References: <189221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189221#issuecomment-1234180402
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said `nix-instantiate --eval -E '(import <nixos-unstable> {}).lib.version'` on your normal user will *likely* give a different output to your root user

I've not spotted anything in hydra that matches that output path but I have no idea how to actually check everywhere

Or it could be a case of having overrides in your `~/.config/nixpkgs/config.nix`?
