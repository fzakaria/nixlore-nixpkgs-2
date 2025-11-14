From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Fri, 14 Nov 2025 03:02:09 +0000
Message-ID: <229475.c3530611287@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-3530611287
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello to anyone still following this issue. I've made some big progress in the last few weeks, and the node-packages.nix file is now just a "mere" 1.25Mib and 35558 LoC(meaning it can be displayed in the Github WebUI now!). however, from what I can tell, most of the remaining 63 packages are either difficult(as in, I've tried before and failed because they suck) or impossible to package atm(mostly because of no lockfiles being available for those packages)

Therefore, while this issue is nowhere near done, it is definitely in a much better place than where it was even just 2 months ago(in fact, it's dropped nearly 1MiB since Oct 1st!). 

Along with that, 66/93 packages removed from nodePackages during that time were added into the main nixpkgs set, with no additional bloaty lockfiles to speak of. I'm very proud of the work I've done, but of course there is always more work to do. If anyone would like to help me package the last few difficult ones with lockfiles(See https://github.com/orgs/NixOS/projects/83/views/1), that would be great!
