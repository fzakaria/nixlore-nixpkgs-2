From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: (Pop!_OS) COSMIC Epoch Desktop Environment
Date: Wed, 18 Jan 2023 06:35:15 +0000
Message-ID: <199563.c1386559626@nixpkgs.nixlore.dev>
In-Reply-To: <199563@nixpkgs.nixlore.dev>
References: <199563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199563#issuecomment-1386559626
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to open an issue on cosmic-epoch, but might as well comment here.

Have you looked into this more, @wsx-udscbt ? I have an idea, but not enough time:

- add an aggregating flake.nix to cosmic-epoch
- use Hyprland as inspiration and add nixos+home-manager modules to cosmic-epoch

I haven't looked at the individual components, but if the individual components do a decent job of installing systemd units, the modules could wind up being fairly simple.
