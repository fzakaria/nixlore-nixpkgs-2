From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 82.0.3 -> 83.0
Date: Tue, 17 Nov 2020 20:47:19 +0000
Message-ID: <104051.c729204544@nixpkgs.nixlore.dev>
In-Reply-To: <104051@nixpkgs.nixlore.dev>
References: <104051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104051#issuecomment-729204544
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added it, hoping it would be easy to "just copy patches from Fedora", since Martin seems motivated and fast at keeping Firefox patched there. However, I'm not the one here doing this Firefox upgrade work in nixpkgs, and the patches *do* seem to be growing in size, not shrinking, so I can't/won't argue strongly against removal.

For whatever it is worth, it does at least look like there is movement again upstream: https://bugzilla.mozilla.org/show_bug.cgi?id=1672944 though I don't know if there's yet a solid timeline/plan for turning it on.
