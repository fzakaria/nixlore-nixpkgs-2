From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: set nixpkgs.pkgs instead of _module.args.pkgs
Date: Tue, 10 Oct 2023 11:15:06 +0000
Message-ID: <259797.c1755097005@nixpkgs.nixlore.dev>
In-Reply-To: <259797@nixpkgs.nixlore.dev>
References: <259797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259797#issuecomment-1755097005
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not super convinced we should be propagating `pkgs` like that

`pkgs` is there for convenience and historical reasons (I guess we could call it that). I don't think having it is all that problematic, albeit unnecessary.

I would think that the main benefit is that you get a `pkgs` in your `nix repl <nixpkgs/nixos>`.
