From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] sane-airscan: 0.99.0 -> 0.99.3
Date: Mon, 01 Jun 2020 17:44:11 +0000
Message-ID: <89320.c637009158@nixpkgs.nixlore.dev>
In-Reply-To: <89320@nixpkgs.nixlore.dev>
References: <89320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89320#issuecomment-637009158
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does not fit CONTRIBUTING.md

You should get your commit to master merged first, only then create the backport commit using `git cherry-pick -x` which makes it very easy to verify the change has been already merged to master first.

Also the PR title should start with `[20.03]` not `[backport]`.
