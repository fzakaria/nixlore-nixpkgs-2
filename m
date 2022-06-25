From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `.zshenv` not loaded in tty's when zsh is the default login shell
Date: Sat, 25 Jun 2022 13:44:37 +0000
Message-ID: <176105.c1166290187@nixpkgs.nixlore.dev>
In-Reply-To: <176105@nixpkgs.nixlore.dev>
References: <176105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176105#issuecomment-1166290187
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved this issue, not a nix problem. Reading the zsh documentation the `.zshenv` file gets loaded at path `$ZDOTDIR/.zshenv` that by default is `$HOME/.zshenv`. So I just needed to move the file into the home folder.
