From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: add autoPrune option
Date: Mon, 26 Dec 2022 12:43:08 +0000
Message-ID: <207544.c1365143214@nixpkgs.nixlore.dev>
In-Reply-To: <207544@nixpkgs.nixlore.dev>
References: <207544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207544#issuecomment-1365143214
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, to be clear, it is not that I disregard maintainers and codeowners and as such. It is just for us commiters, this is not something enforced. It is always something that is done in a "best effort" basis, and even then it doesn't work the majority of time since most maintainers are inactive or very slow to respond. The cases where the maintainers are responsible like you @zowoq is very rare.

For anything that you said about a period of waiting to give reviewers the opportunity to review and such: maybe we should, but this should be documented and ideally automated in some way (like disabling the commit button if there is no reviews from a committer in at least a few days, probably with some way to overwrite for the special cases like security issues). It is not like we generally look at the date of the PR, so having the committer having a rule at its head just make the whole merge process more stressful then it already is.

If you feel really strong about this I would recommend trying to open a RFC. I am not the first committer to merge trivial things fast and I will not be the last.
