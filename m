From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Fri, 25 Feb 2022 20:26:51 +0000
Message-ID: <161003.c1051227855@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1051227855
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, those look like pretty big changes. I propose we merge the work you've done so far and maybe raise separate PRs/issues for those changes?

I agree. This fixes the icon, and while fixing those other things is desirable, I don’t want to scope creep the PR. As the other things get done, PRs can be opened for them.

I’m a little worried about whether this could get too complicated to maintain as pure bash, but I’m hoping it’s not too bad. I think it’s a bigger possible issue that Darwin uses [UTIs][1] instead of mime types for file types.

[1]: https://developer.apple.com/library/archive/documentation/FileManagement/Conceptual/understanding_utis/understand_utis_intro/understand_utis_intro.html
