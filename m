From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak selected packages
Date: Sun, 27 Nov 2022 23:02:53 +0000
Message-ID: <203327.c1328361966@nixpkgs.nixlore.dev>
In-Reply-To: <203327@nixpkgs.nixlore.dev>
References: <203327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203327#issuecomment-1328361966
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to rain too much on the parade here. I also think these PRs are great.

But I think traditionally our bar for jailbreaks in configuration-common is a link to an upstream issue or PR regarding those wrong bounds.
(In rare cases this is important because upstream will respond that the bound is there to prevent a bug. More often for lower bounds, but it has happened for upper bounds.)
Honestly, I personally hate that policy, but I think it exists for a reason. So we should decide if we want to stick with it.
