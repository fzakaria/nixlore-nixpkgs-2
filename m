From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: init at 97.0-2
Date: Thu, 10 Feb 2022 22:23:35 +0000
Message-ID: <151439.c1035592430@nixpkgs.nixlore.dev>
In-Reply-To: <151439@nixpkgs.nixlore.dev>
References: <151439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151439#issuecomment-1035592430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely nothing is happening here because the firefox maintainers are not interested in yet another fork that reuses its `common.nix` that may result in breakage when one of the packages updates it in a incompatible way.

Anyway, since this seems to have been maintained for nearly two months I think i will take a look at it at the weekend to see if it builds and works. Please clean up the merge commits and rebase onto a recent version of the master branch.
