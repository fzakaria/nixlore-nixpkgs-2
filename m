From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Fri, 04 Aug 2023 21:36:44 +0000
Message-ID: <241247.c1666203974@nixpkgs.nixlore.dev>
In-Reply-To: <241247@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#issuecomment-1666203974
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can use `flood` just fine with `transmission` in [my config](https://git.belanyi.fr/ambroisie/nix-config/src/branch/main/modules/services/flood/default.nix). Is it just so you don't have to run a different service? 

EDIT: looking at the repo, yup seems to be the reason. Also you can simply use `TRANSMISSION_WEB_HOME` in the service config rather than an overlay (that way you can still get the package from hydra).
