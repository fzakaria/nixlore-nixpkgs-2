From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: replace --no-clobber with --update=none
Date: Sat, 19 Aug 2023 15:08:24 +0000
Message-ID: <248735.c1685025016@nixpkgs.nixlore.dev>
In-Reply-To: <248735@nixpkgs.nixlore.dev>
References: <248735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248735#issuecomment-1685025016
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Is there a way to trigger the tests `nixosTests.docker-tools` on CI? Is that going to run on hydra or is that an ofborg thing? I've run the tests locally and they pass but it doesn't look like they run automatically on pull requests.

I suppose since they are quite costly to run it requires someone with permissions to trigger them?

EDIT: I found how to trigger the tests [here](https://github.com/NixOS/ofborg#test) and it seems to have worked
