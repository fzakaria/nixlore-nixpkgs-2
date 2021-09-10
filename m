From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.ipfs: Fix startup after unclean shutdown.
Date: Fri, 10 Sep 2021 12:25:59 +0000
Message-ID: <137113.c916866230@nixpkgs.nixlore.dev>
In-Reply-To: <137113@nixpkgs.nixlore.dev>
References: <137113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137113#issuecomment-916866230
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this for a while now, it appears that this allows graceful restarts. I'll keep my eyes open for a more "official" API but this will have to do for now.
