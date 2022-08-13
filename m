From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2841,1092} -> {2901,1131}
Date: Sat, 13 Aug 2022 15:57:29 +0000
Message-ID: <186450.c1214181026@nixpkgs.nixlore.dev>
In-Reply-To: <186450@nixpkgs.nixlore.dev>
References: <186450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186450#issuecomment-1214181026
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it again and it seems like even the current EA is affected (sorry for editing my comment a bazillion times). It looks like the last mainline version where the patch applies is 1108, which I just tested and it suffers from the same performance issue. I’ll try bisecting it.
