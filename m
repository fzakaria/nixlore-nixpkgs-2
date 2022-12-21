From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix File Open Dialog
Date: Wed, 21 Dec 2022 15:57:52 +0000
Message-ID: <206580.c1361556586@nixpkgs.nixlore.dev>
In-Reply-To: <206580@nixpkgs.nixlore.dev>
References: <206580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206580#issuecomment-1361556586
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came to make a PR for this same issue, and found this. 
However my patch only required adding the `wrapGAppsHook`.
You can see here: https://github.com/dvn0/nixpkgs/commit/a76f6d04ca07c2d091f5128fc8e1573ee3b16d97

I don't know enough to meaningfully compare the pros/cons of either patch.
