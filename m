From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 25 Oct 2023 07:25:14 +0000
Message-ID: <122608.c1778669551@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-1778669551
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > managed to find some time to take care of this
> 
> Awesome.
> 
> I hope to merge this soon, so that we have a foundation for further improvements. There's a slight risk that something might break, but this is a leap forward because it replaces ad hoc jq queries by readable and testable code.
> 
> Reviews by others are very much appreciated. Review checklist
> 
> * [ ]  Nix code (solve IFD issue mentioned in review comment, otherwise seems to look good)
> * [ ]  Python idioms/packaging: **help wanted**
> * [ ]  Review the graph code (**nice to have** because it's experimental anyway. Can be deprioritized IMO)

@roberth I have now fixed the IFD. Not sure about to do about the other 2 points. I still need to fix the merge conflicts but it would be great to get some indication if any other major changes would be required before the PR can be merged. I don't really have a lot of time to do a major refactor so if that is required (motivated purely by coding style) then I will probably close this PR. Thanks!
