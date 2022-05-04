From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hare programming language: init
Date: Wed, 04 May 2022 09:02:47 +0000
Message-ID: <170359.c1117081203@nixpkgs.nixlore.dev>
In-Reply-To: <170359@nixpkgs.nixlore.dev>
References: <170359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170359#issuecomment-1117081203
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to see this merged!

> Summarizing: I did not like the code written there. Now I want to test this.

Author of #170569, all fair and I am more than happy to abandon that PR. It would have been nice to receive a poke though so that I could abandon it rather than notice this PR as a rebase conflict post-merge. '^^

Overall, your expression is better and I think you are more competent with Nix than I am. The test suite is only running for `harec` though and not `hare`, will send a PR. Also, note that `hare release` relies on OpenSSH and Git being in `PATH`, whether we want to wrap them I am not sure as they are fairly big and not essential for most Hare usage. I am also not sure why you opt for maintaining a copy `config.mk` rather than rely on `makeFlags` as it means a slightly more complex expression and more “state” in the Nixpkgs repository. Will not send a PR for the latter point though as it may very well be a Nixpkgs idiom I am not familiar with.
