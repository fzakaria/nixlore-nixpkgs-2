From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.ha-ffmpeg: 3.0.2 -> 3.1.0
Date: Sun, 19 Feb 2023 18:29:31 +0000
Message-ID: <216859.c1436059912@nixpkgs.nixlore.dev>
In-Reply-To: <216859@nixpkgs.nixlore.dev>
References: <216859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216859#issuecomment-1436059912
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A commit message should always reflect what is done in the commit, so I wonder why update meta is also a complete reformatting.

"Complete reformatting" is a bit of a stretch...could the commit message be better, sure.

> And when you noticed, that you introduced a mistake in meta.changelog, why didn't you amend the previous commit and instead went for a third one?

Because it saves time to do it that way. I added changelogs on a large scale after the past weeks and I really can't remember where I already added it and where not. Using GitHub to do it after a PR is created is simply the most efficient way for me to do it. It's inevitable that there are typos from time to time. 

> Also empty PR description, where at a minimum the changelog URL should be.

Adding `meta.changelog` was kind of the reason to prevent this in the future. We will then also have it for PRs created by r-ryantm.
