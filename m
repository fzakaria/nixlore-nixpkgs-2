From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs*: normalise names to better fit other packages
Date: Tue, 25 Apr 2023 11:08:58 +0000
Message-ID: <199835.c1521606160@nixpkgs.nixlore.dev>
In-Reply-To: <199835@nixpkgs.nixlore.dev>
References: <199835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199835#issuecomment-1521606160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to merge this now to now have to rebase it another time. The new nodejs_20 is already named like the new style and having this inconsistent in 23.05 is not doing us a favor.

The commit message is good enough for me, I improved the wording with one of the last force pushed a bit and IMO discussing if that commit should be split or not has not a big enough impact that it is worth our time. It can be displayed in the github web UI unlike many other treewide commits which often almost crash your browser. 

I grepped through the tree with ``rg nodejs-1._x`` and only found two old changelog entries, which should not be updated. If I missed anything give me a ping and I'll fix it.
