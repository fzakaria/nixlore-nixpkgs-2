From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Tue, 19 Jan 2021 20:57:09 +0000
Message-ID: <109585.c763136367@nixpkgs.nixlore.dev>
In-Reply-To: <109585@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#issuecomment-763136367
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of creating a merge commit, you usually want to `git pull --rebase` which will automatically rebase your local changes on top of wherever you're pulling from. If there are conflicts, you'll be able to fix them and `git rebase --continue` until your changes are "compatible" with wherever you pulled from.

@ofborg eval
