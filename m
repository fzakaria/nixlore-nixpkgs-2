From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix update script (6th rev)
Date: Mon, 14 Mar 2022 13:00:09 +0000
Message-ID: <163844.c1066755471@nixpkgs.nixlore.dev>
In-Reply-To: <163844@nixpkgs.nixlore.dev>
References: <163844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163844#issuecomment-1066755471
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bot has run: https://r.ryantm.com/log/updatescript/k3s/2022-03-14.log

But this is wrong:
`NIXPKGS_K3S_FOLDER=/var/cache/nixpkgs-update/updatescript/worktree/k3s//var/cache/nixpkgs-update/updatescript/worktree/k3s/pkgs/applications/networking/cluster/k3s/`

The bot is likely using `nixpkgs-unstable` to run scripts.
As this PR [hasn't reached nixpkgs-unstable yet](https://nixpk.gs/pr-tracker.html?pr=163844).
To confirm issue, will wait for:
1) this PR #163844 to reach `nixpkgs-unstable`
2) another bot run

I expect the bot to be pleased.
