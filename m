From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Tue, 12 Jul 2022 16:18:40 +0000
Message-ID: <180732.c1181976120@nixpkgs.nixlore.dev>
In-Reply-To: <180732@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#issuecomment-1181976120
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed the 4.0.1 update and added the patches to devendor aubio and qscintilla (~~which will be upstreamed soon~~ - PRs have been merged) and the PR to move most of the vendored dependency-building to the CMake build-time rather than in the `linux-prebuild.sh` script

In addition, I also added a `checkPhase` which run the same tests as the GitHub Actions CI workflow that Sonic Pi uses to run tests
