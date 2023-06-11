From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: Nushell configuration
Date: Sun, 11 Jun 2023 23:51:07 +0000
Message-ID: <193880.c1586381584@nixpkgs.nixlore.dev>
In-Reply-To: <193880@nixpkgs.nixlore.dev>
References: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-1586381584
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.fish.enable` also does stuff like add hooks to the fish config to source environmental variables set via `environment.variables` at startup. It's generally desirable to have that for a login shell, because otherwise you may end up without stuff like `PATH` or `LOCALE_ARCHIVE` set.
