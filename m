From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-offline: unstable-2022-02-06 -> 1.8.4
Date: Sun, 13 Feb 2022 15:20:28 +0000
Message-ID: <159854.c1038189525@nixpkgs.nixlore.dev>
In-Reply-To: <159854@nixpkgs.nixlore.dev>
References: <159854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159854#issuecomment-1038189525
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't mean to block this PR from merging, but this is actually [v1.8.4](https://github.com/rickysarraf/apt-offline/releases/tag/v1.8.4), looks like we switched to unstable version due to https://github.com/NixOS/nixpkgs/pull/128070#issuecomment-868752834 and maybe we can try again to switch this back to tagged release.

Update: took the liberty to do that, there is no change on hash.
@ofborg build apt-offline
