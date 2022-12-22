From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs: 10.1 -> 10.2
Date: Thu, 22 Dec 2022 18:31:25 +0000
Message-ID: <174688.c1363215248@nixpkgs.nixlore.dev>
In-Reply-To: <174688@nixpkgs.nixlore.dev>
References: <174688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174688#issuecomment-1363215248
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I'm pretty certain this is due to an uncleanly-applied patch (which is a change that I added to fix upstream's openssl bug) so I'll post an updated patch that applies without erroring out
