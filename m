From: "dmarcoux" <dmarcoux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing desktop file for ranger
Date: Sun, 07 Jun 2020 20:53:50 +0000
Message-ID: <89432.c640278359@nixpkgs.nixlore.dev>
In-Reply-To: <89432@nixpkgs.nixlore.dev>
References: <89432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89432#issuecomment-640278359
X-GitHub-Login: dmarcoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn I did install ranger using home-manager. I checked `~/.nix-profile`, but it symlinks to `/nix/var/nix/profiles/per-user/my_user/profile`. The symlink is broken since the last directory (so `profile`) doesn't exist. I do have `/nix/var/nix/profiles/per-user/my_user` and under it, many directories related to home-manager (like `home-manager`, home-manager-1-link`, `home-manager-2-link`, etc...). In the most recent home-manager generations, I do have ranger's desktop file and many others. Is this all expected?
