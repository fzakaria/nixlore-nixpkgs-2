From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix libdbusmenu on kde
Date: Mon, 13 Feb 2023 19:27:10 +0000
Message-ID: <210593.c1428530629@nixpkgs.nixlore.dev>
In-Reply-To: <210593@nixpkgs.nixlore.dev>
References: <210593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210593#issuecomment-1428530629
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Seems that vscode.tests just alias to pkgs.test, and I think that at any given time a number of pkg are always broken, especially on master
> 
> Oh wow, it seems like that's a bug I introduced 3 years ago and noone noticed...? But maybe it's also got to do with the unfree license somehow...

When did you introduce it? Maybe I can reverse it.
