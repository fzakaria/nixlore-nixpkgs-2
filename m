From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.23.3+k3s1 -> 1.23.4+k3s1
Date: Mon, 14 Mar 2022 14:00:17 +0000
Message-ID: <164110.c1066829158@nixpkgs.nixlore.dev>
In-Reply-To: <164110@nixpkgs.nixlore.dev>
References: <164110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164110#issuecomment-1066829158
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes proposed here are correct. We could merge this PR. But I think we need to further investigate one issue:

At: https://r.ryantm.com/log/updatescript/k3s/2022-03-14.log

There is a problem:
`NIXPKGS_K3S_FOLDER=/var/cache/nixpkgs-update/updatescript/worktree/k3s//var/cache/nixpkgs-update/updatescript/worktree/k3s/pkgs/applications/networking/cluster/k3s/`

I wonder if this problem will be solved next time bot is triggered or patch #163844 hasn't worked.
