From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacevim does not read global config when started from any directory other than $HOME
Date: Thu, 14 Oct 2021 17:56:31 +0000
Message-ID: <141626.c943588878@nixpkgs.nixlore.dev>
In-Reply-To: <141626@nixpkgs.nixlore.dev>
References: <141626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141626#issuecomment-943588878
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should never read the init.toml outside the derivation from what I wrote.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/spacevim/default.nix#L62
