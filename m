From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.simpleOptions: new function to simplify options declaration
Date: Thu, 01 Jun 2023 08:54:55 +0000
Message-ID: <234990.c1571630141@nixpkgs.nixlore.dev>
In-Reply-To: <234990@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990#issuecomment-1571630141
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not eager to merge this yet, as we'll have to teach everyone and our documentation is already strained, 

Ok, adding "stand alone project" to PR description "alternatives" section.

> but I think it's worth playing around with.

Check cruel-intentions/nixpkgs#1 for some test changing services/misc/nix-daemon.nix and system/boot/systemd.nix to use this function

And cruel-intentions/nixpkgs#2 for nullOr (alias), mdDoc (alias) and type inference of default
