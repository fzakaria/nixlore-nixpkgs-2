From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: check NixOS/Nixpkgs manual builds for PRs to stable
Date: Sun, 02 Apr 2023 13:22:54 +0000
Message-ID: <224148.c1493331160@nixpkgs.nixlore.dev>
In-Reply-To: <224148@nixpkgs.nixlore.dev>
References: <224148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224148#issuecomment-1493331160
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A better solution is move both of the manual builds (nixpkgs/nixos) to ofborg.

Can you say that here then, where it was decided to leave the functionality as GitHub Actions rather than implementing in OfBorg? https://github.com/NixOS/ofborg/pull/609

> As a github action can't start another github action the automated backport PR won't start a build of the nixos manual.

Side note, but this is obviously solvable since you can dispatch a workflow with a PR number parameter against the PR commit from the backport workflow (to get the manual workflows to show up and run the same on automated PRs), but I understand that doing this in OfBorg is less hacky and just the better solution
