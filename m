From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 12.10.8 -> 13.0.3
Date: Sun, 31 May 2020 08:53:10 +0000
Message-ID: <89239.r421474402@nixpkgs.nixlore.dev>
In-Reply-To: <89239@nixpkgs.nixlore.dev>
References: <89239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89239#pullrequestreview-421474402
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great work! I've done a few manual tests and it seems to work well.

Maybe you could add some comments on the changes that aren't just straight up version upgrades? Like the `gitaly` `gitlab-shell` config moving into `gitaly.toml` with a link to  https://gitlab.com/gitlab-org/gitaly/-/issues/2182. Also, did you make changes to the `upgrade.py` script without commiting them or does it just work now?
