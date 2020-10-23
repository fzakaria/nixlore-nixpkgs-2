From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-build-vms: use `pkgs.qemu` for virtualisation
Date: Fri, 23 Oct 2020 20:57:17 +0000
Message-ID: <101473.c715586261@nixpkgs.nixlore.dev>
In-Reply-To: <101473@nixpkgs.nixlore.dev>
References: <101473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101473#issuecomment-715586261
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andir I can take care of it as well here :) Not sure if I can get to it tonight though.

I think you'll need the change proposed in this PR anyway. The entire test runner script has to be a bit refactored. Currently we are specifying the qemu package on waaaaay too many places. I'd like the module system to be the only place where it is being defined and then we just stick with that.
