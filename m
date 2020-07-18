From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Sat, 18 Jul 2020 12:53:09 +0000
Message-ID: <93365.r451054687@nixpkgs.nixlore.dev>
In-Reply-To: <93365@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#pullrequestreview-451054687
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this!

Apart from the comments below, a few more notes:

* Your second commit doesn't match our contribution guidelines. You may want to rename it to e.g. `maintainers: add fzakaria`
* When pressing `<C-p>` in Vim, I get the error that `fzf` is not found when testing this in a pure shell-env. It would make sense IMHO to add those external dependencies as a wrapper to the package.
