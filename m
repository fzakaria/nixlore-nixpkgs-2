From: "ajkavanagh" <ajkavanagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Add keymap support
Date: Fri, 27 May 2022 19:49:03 +0000
Message-ID: <168600.c1139979987@nixpkgs.nixlore.dev>
In-Reply-To: <168600@nixpkgs.nixlore.dev>
References: <168600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168600#issuecomment-1139979987
X-GitHub-Login: ajkavanagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ sorry for the noise!  I'm still (very) new to NixOS/Nix and was trying to work out why I couldn't set `console.keyMap` in my `configuration.nix`.  It does appear that the code you posted is interacting with my issue.  I'm guessing that *if* I set `useXbkConfig` and `console.keyMap` in my `configuration.nix` then the error will occur?  Would that make sense?  I'm guessing that `mkIf` makes `console.keyMap` if the `if` condition is met, otherwise doesn't try to?  I will do some experimentation.
