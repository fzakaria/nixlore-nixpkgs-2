From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: consistent pandoc version
Date: Thu, 14 Apr 2022 12:00:27 +0000
Message-ID: <168598.c1099112178@nixpkgs.nixlore.dev>
In-Reply-To: <168598@nixpkgs.nixlore.dev>
References: <168598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168598#issuecomment-1099112178
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj 

> What about using pandoc from the current git checkout? The only problem would be if pandoc is broken for reasons unrelated the current PR, but that should be sorted out by rebasing once the problem is fixed.

From the PR body:

> I also considered using the version from the current Nixpkgs branch, but decided against it as it's unlikely that e.g. the person bumping Pandoc will remember to regenerate the manual.

This would not have prevented the problems seen today.
