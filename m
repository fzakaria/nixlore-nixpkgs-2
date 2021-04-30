From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.trollius: remove, adjust downstream dependencies
Date: Fri, 30 Apr 2021 08:17:39 +0000
Message-ID: <121094.c829927650@nixpkgs.nixlore.dev>
In-Reply-To: <121094@nixpkgs.nixlore.dev>
References: <121094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121094#issuecomment-829927650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the most controversial commit ist the one about limiting autobahn to Python 3. But if there are really still users that need Python 2.7 support, they should simply pin nixpkgs.

We are not evaluating python27 by default so I wouldn't be surprised if it is already broken and we are actively removing python27 so thats fine for me.
