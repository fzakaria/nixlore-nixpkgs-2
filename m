From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` crashes/quits DE/WM
Date: Sat, 27 Nov 2021 17:21:19 +0000
Message-ID: <146727.c980728819@nixpkgs.nixlore.dev>
In-Reply-To: <146727@nixpkgs.nixlore.dev>
References: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727#issuecomment-980728819
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As author of the breaking PR I'm really sorry that this happened and I understand the frustration. Of course I'm not against reverting this PR if it breaks people's systems but if it isn't reverted this weekend I'll take some time during this weekend and try to reproduce and fix the mentioned issues. Again, I'm not saying people should just live with their broken systems until I find some magic solution so if it's coming to a revert I'll live with rebuilding an improved PR.

One thing that should be considered if this is reverted is whether to revert it on both master and 21.11 or just on 21.11 (people just seemed to have lived with the issues on unstable). Again, I'm not telling anyone what to do here, just adding this to consider.
