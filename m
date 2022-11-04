From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vim tridactyl
Date: Fri, 04 Nov 2022 09:16:54 +0000
Message-ID: <199042.c1303157238@nixpkgs.nixlore.dev>
In-Reply-To: <199042@nixpkgs.nixlore.dev>
References: <199042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199042#issuecomment-1303157238
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`YouCompleteMe` also uses submodules but was stable for me for quite some time. This PR broke it. And submodules should be afaik stable in general because they refer to a specific commit in the other repository (proof me wrong).

In general: In my opinion (and I know some other maintainers feel the same way), you should not merge your own PRs directly. I can understand when you merge them after a few days if no one has reviewed them, but that was not the case with this and many other PRs.
