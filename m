From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] siduck76-st: init at 0.8.4
Date: Sat, 04 Sep 2021 11:00:29 +0000
Message-ID: <136675.c912954246@nixpkgs.nixlore.dev>
In-Reply-To: <136675@nixpkgs.nixlore.dev>
References: <136675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136675#issuecomment-912954246
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome and thanks for your contribution!

> Add package: siduck76-st.nix (A very popular custom build of st)

You should also add the package to `pkgs/top-level/all-packages.nix`.

> Sorry all commits do not match CONTRIBUTING guideline :p

You can try [`git rebase`](https://docs.github.com/en/get-started/using-git/about-git-rebase) in this case, do a force push when you are done.
There should be exactly 2 commits with the following commit message:

- `maintainers: add narutoxy` for the `maintainers/maintainer-list.nix` edit
- `siduck76-st: init at 0.8.4` for the rest
