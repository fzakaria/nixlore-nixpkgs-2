From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shiny: pass pytest -o options as single arguments
Date: Sun, 13 Dec 2026 22:19:34 +0000
Message-ID: <601678.c7681530191@nixpkgs.nixlore.dev>
In-Reply-To: <601678@nixpkgs.nixlore.dev>
References: <601678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601678#issuecomment-7681530191
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, quite a few.  Same bug in other places, mostly list elements holding two args, hooks reading a list as a plain variable so only the first element gets used, and env vars that aren't exported anymore.  Here's the full list.

- #601675
- #601680
- #601683
- #601685
- #601686
- #601688
- #601690
- #601692
- #601693
- #601694
- #601695
- #601696
- #601697
- #601698
- #601699
- #601701
- #601703
- #601704
- #601705
- #601707
- #601991
- #602072
- #602073
- #602074
- #602075
- #602076
- #602077
- #602078
- #602079
- #602080
- #602081
- #602082
- #602083
- #602084
- #602085
- #602086
- #602087
- #602088
- #602089

The npmHooks part is already covered by #487096, so I left that one out.
