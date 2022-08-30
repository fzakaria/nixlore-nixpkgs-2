From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.11.{1.8356,3.3882} -> 5.11.{9.10046,10.4400}
Date: Tue, 30 Aug 2022 07:45:47 +0000
Message-ID: <188774.c1231276978@nixpkgs.nixlore.dev>
In-Reply-To: <188774@nixpkgs.nixlore.dev>
References: <188774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188774#issuecomment-1231276978
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, I was already planning to consolidate the info into a single file when I saw your comment in fact :)

I've pushed an update which hopefully simplifies this satisfactorily. `update.sh` now updates all three platforms and can be run either directly or via the update.nix incantation @doronbehar mentioned, from any directory. In the meanwhile, Zoom has released yet another new version on Linux, so I bumped to that as well (5.11.10.4400).
