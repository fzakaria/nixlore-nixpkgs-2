From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: add update script
Date: Sat, 23 Jul 2022 20:08:09 +0000
Message-ID: <182128.c1193181964@nixpkgs.nixlore.dev>
In-Reply-To: <182128@nixpkgs.nixlore.dev>
References: <182128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182128#issuecomment-1193181964
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do wonder, to what extent do you think this applies? A huge percentage of PRs make formatting changes in the same commit as functional changes. I think that if we required all of those to seperately commit formatting related stuff we would have a lot of history bloat.

For formatting changes that don't make up the bulk of the changed lines, I agree with you; though ideally that wouldn't be the case, I find those acceptable. Here, though, a majority of the changes to `common.nix` are formatting changes, which I find to be distracting.
