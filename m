From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Mon, 07 Dec 2020 00:52:39 +0000
Message-ID: <105846.c739602744@nixpkgs.nixlore.dev>
In-Reply-To: <105846@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#issuecomment-739602744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rb2k Yes, though I usually use the `NIX_PATH=nixpkgs=. nixpkgs-review pr --checkout commit 105846`; the `--checkout` option makes sure that it uses _exactly_ the commit in your PR, instead of putting your PR on top of current `master` (thus being more reproducible).

which is not what we want because the could lead to immediate failures after merging. Otherwise we would need to rebase PRs before merging. Please do not run nixpkgs-review with your modified NIX_PATH or otherwise I can't really trust it.

> I think we're good to go here.

Not really. This is nixpkgs-review on darwin which only build a 10th of the rebuilds on linux.
