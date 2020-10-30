From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: byobu can't find greadlink or tmux on macOS, needs coreutils-prefixed and tmux as deps to work right
Date: Fri, 30 Oct 2020 18:26:29 +0000
Message-ID: <98815.c719722901@nixpkgs.nixlore.dev>
In-Reply-To: <98815@nixpkgs.nixlore.dev>
References: <98815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98815#issuecomment-719722901
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sneak #90430 has recently been merged on master, would you be able to try byobu from master?
`nix-shell -I nixpkgs=channel:nixpkgs-unstable -p byobu`
