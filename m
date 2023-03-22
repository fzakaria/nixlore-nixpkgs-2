From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Wed, 22 Mar 2023 17:11:28 +0000
Message-ID: <222236.c1479956047@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1479956047
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, don't think it's worth discussing over English words, so let's say that this makes fonts render badly on a ~195DPI screen. I can't test with >200 screen until this Saturday, but if the behavior is the same between the laptop screen (195DPI) and external monitors (223DPI), then my point is that this flag is inverse. Setting `fonts.optimizeForVeryHighDPI.enable = true` should make fonts render good, not bad. See the screenshot: ![2023-03-22_11-03-1679499704](https://user-images.githubusercontent.com/627285/226983768-570b69be-3245-4ed8-8cb7-2e9e28ce2dd0.jpg)

In the worst case, it'll be either ~broken~ looking bad on the laptop or ext monitors depending on this flag and I'll confirm that this weekend.

EDIT: before the changes from #194594 and this PR were in, fonts were rendering "correctly" on both 195 and 223 dpi screens.
