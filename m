From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint: Restoring from backup not working
Date: Sat, 18 Jun 2022 21:17:43 +0000
Message-ID: <116473.c1159565519@nixpkgs.nixlore.dev>
In-Reply-To: <116473@nixpkgs.nixlore.dev>
References: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473#issuecomment-1159565519
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the nix way might be something like this: https://github.com/7FM/nixpkgs/commit/8b1473feee463caacb0f61cc12f02afdd169cb89
However, now the restore procedure fails one step later when it tries to restart the octoprint service via `sudo service octoprint restart`. Octoprint itself also has an option `serverRestartCommand` to change this restart command. Yet, I do not know if there exists a nice way to restart octoprint in an unprivileged manner. Maybe someone with more knowledge about systemd stuff can help here.
