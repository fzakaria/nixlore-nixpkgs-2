From: "DarkArc" <DarkArc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xserver.enable` needs to be true for `programs.ssh.askPassword` to have an effect
Date: Sun, 25 Oct 2026 21:09:41 +0000
Message-ID: <139546.c6403318825@nixpkgs.nixlore.dev>
In-Reply-To: <139546@nixpkgs.nixlore.dev>
References: <139546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139546#issuecomment-6403318825
X-GitHub-Login: DarkArc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems potentially worth reopening in light of Plasma dropping X11 support.

https://github.com/NixOS/nixpkgs/pull/492840 seems kind of in the direction of improving things by avoiding the `ssh_askpass: exec(): No such file or directory` error.

However, it seems this is still the status quo for whether or not to use AskPassword, see:

- https://github.com/NixOS/nixpkgs/blob/3ec636362e1816bc2f0888fa0fa2c69f1bc9e504/nixos/modules/programs/ssh.nix#L80-L85
- https://github.com/NixOS/nixpkgs/blob/3ec636362e1816bc2f0888fa0fa2c69f1bc9e504/nixos/modules/services/desktop-managers/plasma6.nix#L266
