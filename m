From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Fri, 30 Dec 2022 17:01:41 +0000
Message-ID: <175586.c1368012288@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1368012288
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Home Manager doesn't have to use `mdDoc` until they've updated their tooling, or they could make an instantaneous switch if they like. They control both their modules and their tooling, so I don't see a problem here.

Except for stuff like ~`mkEnableOption`,~ `mkAliasOptionModule`, ~etc~: https://github.com/nix-community/home-manager/issues/3543#issuecomment-1368008765

I guess nmd could just use `(pkgs.nixosOptionsDoc { ... }).optionsJSON`.
