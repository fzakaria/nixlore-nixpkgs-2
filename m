From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphviz_2_32, guitone: remove
Date: Thu, 25 Nov 2021 19:10:41 +0000
Message-ID: <147397.c979430010@nixpkgs.nixlore.dev>
In-Reply-To: <147397@nixpkgs.nixlore.dev>
References: <147397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147397#issuecomment-979430010
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Snap, I just realised that I read the grep output wrong: There is one user of `graphviz_2_32`, it's `guitone`.

But guitone isn't used itself anywhere. It hasn't seen a release in 11 years (6a09974e0f53305ab5f411d1388acdfb264d1441) and is unmaintained in Nixpkgs. So I'd propose to remove it as well, even though it wouldn't be too hard to fix `graphviz_2_32`.
