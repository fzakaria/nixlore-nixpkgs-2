From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Tue, 24 May 2022 10:06:55 +0000
Message-ID: <173782.c1135705586@nixpkgs.nixlore.dev>
In-Reply-To: <173782@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#issuecomment-1135705586
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `port` subcommand seems to require gir files in `XDG_DATA_DIRS` but that should probably be picked up from each project’s development shell when needed.

Though I tried running `blueprint-compiler port` in the repository for `gnome-control-center` in `nix-shell ~/Projects/nixpkgs -A gnome.gnome-control-center --run fish` and got “No UI files found.” so it does not actually seem to work.
