From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Thu, 27 Jul 2023 16:16:46 +0000
Message-ID: <118661.c1653934982@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-1653934982
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why I got [bdddb46#commitcomment-122875121](https://github.com/NixOS/nixpkgs/commit/bdddb46f4b058465ad53134d4a118671f9956662#commitcomment-122875121) on PR merge, it was not a direct push. What is wrong?

Because GitHub is eventually-consistent and at the time the action checked it did not yet attach the PR information to the API response.
