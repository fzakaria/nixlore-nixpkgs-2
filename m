From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Thu, 20 Apr 2023 19:59:08 +0000
Message-ID: <204303.c1516873492@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1516873492
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also think splicing should be removed, in favor of something more explicit or less leaky.

@fgaz I have been working on something similar.  It's not finished, but I've posted the work-in-progress before I factor in your `overrideHost`/`overrideBuild` idea, which solves one of the problems I ran into.  https://github.com/NixOS/nixpkgs/issues/227327

Thanks to @Artturin for letting me know about this.
