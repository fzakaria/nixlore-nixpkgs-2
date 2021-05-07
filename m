From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 07 May 2021 18:55:51 +0000
Message-ID: <118661.c834693289@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-834693289
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Could someone merge a few PRs manually and time how long it takes for GitHub to propagate that?
>
>Delaying the test seems fine to me, as long as it's predictably short for the vast majority of cases.

Presumably one could do a check immediately, and only wait if it is a suspected direct push. Can we also ask this action to be always performed last?
