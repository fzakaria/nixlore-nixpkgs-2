From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-build-vms: use `pkgs.qemu` for virtualisation
Date: Fri, 23 Oct 2020 18:49:06 +0000
Message-ID: <101473.c715518953@nixpkgs.nixlore.dev>
In-Reply-To: <101473@nixpkgs.nixlore.dev>
References: <101473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101473#issuecomment-715518953
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's intended to be a testing tool as it only starts a QEMU user session just like the NixOS testing framework.
> 
> > In any case, I think it would be better if testing-python.nix would take an interactive option, to make more obvious what's going on.
> 
> Not sure if having another option doing (usually) the exact same thing is an actual benefit. Improving the option's description may be better.

Actually, the change I did in #49403 adds the `driverInteractive` attribute that will use the full-blown QEMU for local test execution (including sdl, audio, gtk, …).
