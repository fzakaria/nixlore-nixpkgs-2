From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] denaro: 2023.6.2 -> 2023.8.0
Date: Thu, 24 Aug 2023 06:06:46 +0000
Message-ID: <250883.c1691057120@nixpkgs.nixlore.dev>
In-Reply-To: <250883@nixpkgs.nixlore.dev>
References: <250883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250883#issuecomment-1691057120
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep it crashes if gdk-pixbuf isn't in your profiles. Adding gdk-pixbuf 
to runtimeDeps fixes this. Unfortunately I'm not a nixpkgs committer so 
I cannot push the fix, and the fix is needed on an unchanged line so I 
cannot add a review suggestion to r-ryantm due to GitHub limitations. 
Should I open another PR for that?
