From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers #115028
Date: Fri, 05 Mar 2021 18:16:00 +0000
Message-ID: <115133.c791594466@nixpkgs.nixlore.dev>
In-Reply-To: <115133@nixpkgs.nixlore.dev>
References: <115133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115133#issuecomment-791594466
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@i077 well I bring up perhaps 3 issues only the first of which is immediately relevant:
- (i) this patch (a) to update (thereby fixing) ldc and (b) making it possible to have a working dub, is ready to go, (unless there are other things that need to be done for the patch); rather nicely it appears to offer a fix for a few other D related packages in nixpkgs.

and as you mention (musings brought up by me, and not of direct relevance):
- (ii) "DMD is currently (and has been for a while) broken on nixpkgs".
- (iii) "It may be desirable to pick, for each D package, which D compiler to use". _For which I wonder, whether down the line it might be possible to have a dcompiler option that can be set with the default there perhaps at ldc (or in future gdc), ...?_

So is this (i) ready to go? or is there more that needs to be seen to?

@SuperSandro2000 @i077 thanks again
