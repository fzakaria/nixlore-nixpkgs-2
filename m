From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Wed, 26 May 2021 08:46:31 +0000
Message-ID: <124261.c848588776@nixpkgs.nixlore.dev>
In-Reply-To: <124261@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#issuecomment-848588776
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, running `PAGER=true NIX_PATH= nix-env -qaP --no-name --out-path -f $PWD --arg checkMeta true` locally (which is the closest I can get to ofborg I guess), the warning does not get logged.
