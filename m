From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 10 Aug 2022 14:45:01 +0000
Message-ID: <122608.r1068382175@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#pullrequestreview-1068382175
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> managed to find some time to take care of this

Awesome.

I hope to merge this soon, so that we have a foundation for further improvements.
There's a slight risk that something might break, but this is a leap forward because it replaces ad hoc jq queries by readable and testable code.

Reviews by others are very much appreciated. Review checklist
 - [ ] Nix code (solve IFD issue mentioned in review comment, otherwise seems to look good)
 - [ ] Python idioms/packaging: **help wanted**
 - [ ] Review the graph code (**nice to have** because it's experimental anyway. Can be deprioritized IMO)
