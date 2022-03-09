From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: more `makeDesktopItem` cleanups
Date: Wed, 09 Mar 2022 17:58:26 +0000
Message-ID: <163468.c1063203612@nixpkgs.nixlore.dev>
In-Reply-To: <163468@nixpkgs.nixlore.dev>
References: <163468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163468#issuecomment-1063203612
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the absolute path does weird things to some desktop environments that track things by path (notably Plasma), and even if you really want the full path, you need to use `placeholder "out"`, not `$out`,  as the latter gets passed through as-is.
