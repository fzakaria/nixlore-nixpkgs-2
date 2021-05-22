From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Sat, 22 May 2021 18:19:51 +0000
Message-ID: <123720.c846445537@nixpkgs.nixlore.dev>
In-Reply-To: <123720@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#issuecomment-846445537
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if you don't set the target host it is copied from the build host. So you have to explicitly pass `--target-host localhost` as well, in which case the line I linked will unset the variable.
