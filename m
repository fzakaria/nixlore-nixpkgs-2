From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] coturn: apply patch for CVE-2020-26262
Date: Mon, 11 Jan 2021 19:38:59 +0000
Message-ID: <109043.c758177432@nixpkgs.nixlore.dev>
In-Reply-To: <109043@nixpkgs.nixlore.dev>
References: <109043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109043#issuecomment-758177432
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not liking that we backport new features with this release. Are they optional? If so, can we keep them disabled? Otherwise we can always just apply this patch:
https://github.com/coturn/coturn/commit/abfe1fd08d78baa0947d17dac0f7411c3d948e4d.patch
