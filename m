From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` crashes/quits DE/WM
Date: Sat, 27 Nov 2021 18:31:59 +0000
Message-ID: <146727.c980781821@nixpkgs.nixlore.dev>
In-Reply-To: <146727@nixpkgs.nixlore.dev>
References: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727#issuecomment-980781821
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As author of the breaking PR I'm really sorry that this happened and I understand the frustration.

Thanks! I'm really frustrated by this kind of issue (it's currently my main frustration with NixOS but luckily such regressions are very rare - although not rare enough) but of course my frustration is not with you. There where a lot of things that went wrong here (no VM test that could've catched it, not enough reviews, too quickly merged, to few bug reports/complaints, etc.) and I hope that we can improve the process over time (I'll try to help with that as good as I can - e.g. I hope that I'll have time soon to write a VM test that could catch this issue before it hits a channel: #146809 - also huge thanks to @Artturin for #147272 which seems like a good idea in general).

> Again, I'm not saying people should just live with their broken systems until I find some magic solution so if it's coming to a revert I'll live with rebuilding an improved PR.

I'm definitely also for reverting it ASAP, especially with the NixOS 21.11 release imminent. Huge thanks to @nrdxp for sharing that opinion.

> people just seemed to have lived with the issues on unstable

That's something I find really strange... No idea why there where so few reports :o (maybe it doesn't affect KDE/Gnome (as much), people didn't want to open a bug report without additional information, or most did indeed just live with it).

> rebuilding an improved PR

One request: Please ping me for a review. Thanks :)
(One unfortunate issue with the last PR was that it wasn't mentioned in #74899 so I only got the notification when the issue was closed by merging the PR (https://github.com/NixOS/nixpkgs/issues/74899#event-5479504551). I should've still added a comment and tested it but I was very low on time and hoped that it'd be fine this time.)
