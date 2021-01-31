From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Sun, 31 Jan 2021 02:00:50 +0000
Message-ID: <109585.r579846615@nixpkgs.nixlore.dev>
In-Reply-To: <109585@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#pullrequestreview-579846615
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`kdeFrameworks` doesn't appear in `nix repl .`, which is probably why eval failed. I changed `kdeFrameworks` to `plasma5Packages`, reordered the commits, and force-pushed, which fixed the eval error.

Now, diff LGTM. GitHub ID also checks out. Thanks :)

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
