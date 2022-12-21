From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix File Open Dialog
Date: Wed, 21 Dec 2022 16:37:28 +0000
Message-ID: <206580.c1361640852@nixpkgs.nixlore.dev>
In-Reply-To: <206580@nixpkgs.nixlore.dev>
References: <206580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206580#issuecomment-1361640852
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I came to make a PR for this same issue, and found this. 
> However my patch only required adding the `wrapGAppsHook`.
> You can see here: https://github.com/dvn0/nixpkgs/commit/a76f6d04ca07c2d091f5128fc8e1573ee3b16d97
> 
> I don't know enough to meaningfully compare the pros/cons of either patch.

I found it double-wrapps the output. Look in the `result/bin` folder to check
