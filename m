From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: check NixOS/Nixpkgs manual builds for PRs to stable
Date: Sat, 01 Apr 2023 00:00:54 +0000
Message-ID: <224148.r1367760384@nixpkgs.nixlore.dev>
In-Reply-To: <224148@nixpkgs.nixlore.dev>
References: <224148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224148#pullrequestreview-1367760384
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It's intentionally disabled for release branches. 

As a github action can't start another github action the automated backport PR won't start a build of the nixos manual. 

I realise it would have helped in your case as it was a manual backport but it doesn't help for the majority of PRs.
