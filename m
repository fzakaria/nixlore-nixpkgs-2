From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs config (e.g. allowUnfree) when using `nix profile`
Date: Wed, 21 Oct 2020 08:04:41 +0000
Message-ID: <101101.c713388180@nixpkgs.nixlore.dev>
In-Reply-To: <101101@nixpkgs.nixlore.dev>
References: <101101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101101#issuecomment-713388180
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around this by running `NIXPKGS_ALLOW_UNFREE=1 nix profile --impure`, but this shouldn't be a long term solution.

Nix issue about this: https://github.com/NixOS/nix/issues/3949 . There are plans for fixing this mentioned here: https://github.com/NixOS/nix/issues/3843#issuecomment-706084621
