From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add extraPackages option
Date: Sun, 13 Jun 2021 15:30:41 +0000
Message-ID: <126759.c860229344@nixpkgs.nixlore.dev>
In-Reply-To: <126759@nixpkgs.nixlore.dev>
References: <126759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126759#issuecomment-860229344
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any particular reason not to use the path of the btrfs-progs directly (a la `preHook = "${pkgs.btrfs-progs}/bin/btrfs [...]";`), but to take it from the `PATH` environment variable instead?
In the absence of a good motivation I would argue improving the general Nix documentation to teach its capabilities is preferable to the complexity of adding a configuration option for every case where users provide a shell snippet.
