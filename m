From: "saidelmark" <saidelmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: any nix command can't resolve link chains
Date: Sat, 10 Jun 2023 21:11:27 +0000
Message-ID: <236469.c1585816857@nixpkgs.nixlore.dev>
In-Reply-To: <236469@nixpkgs.nixlore.dev>
References: <236469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236469#issuecomment-1585816857
X-GitHub-Login: saidelmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same problem, but I use `stow` for dotfiles symlinks.
Removed the links, copied the files to `~/.config`, updated all packages and replaced the files with links again. Now all nix commands work.
