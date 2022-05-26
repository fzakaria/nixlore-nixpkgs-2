From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: GameScope
Date: Thu, 26 May 2022 03:16:42 +0000
Message-ID: <162562.c1138104775@nixpkgs.nixlore.dev>
In-Reply-To: <162562@nixpkgs.nixlore.dev>
References: <162562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162562#issuecomment-1138104775
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, yes.

I think it'd be sufficient to make gamescope dependent on the output paths instead of the subproject build result; just like any other dependency.  
Should gamescope require special versions of those dependencies in the future, we should be able to easily provide those.

Were you able to make gamescope work from within Steam (as in: `/nix/store/blah-gamescope/bin/gamescope %command%`)? When I tried that, it was unable to find a free X11 socket for xwayland due to what seems like the bubblewrap container interfering with UIDs?
