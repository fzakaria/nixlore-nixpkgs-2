From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 14:38:29 +0000
Message-ID: <144949.r799547082@nixpkgs.nixlore.dev>
In-Reply-To: <144949@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#pullrequestreview-799547082
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First great work. This PR is great!

I would prefer it without the formatting changes though, this makes it really difficult to review since this PR is already big. Not that I will ask you to undo the formatting changes, however I will just ask you to avoid doing this in next PRs (keep in mind this is my personal opinion and may not reflect the opinion from other reviewers here nixpkgs).

Other considerations:
- maybe rename the commit to `treewide: rename name to pname&version part 1`, since treewide is the more common usage for PRs that affects multiple parts here in nixpkgs
- I think this PR needs to be retarget to `staging` considering the number of rebuilds
