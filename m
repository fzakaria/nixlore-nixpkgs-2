From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-shepherd: init at 0.8.1
Date: Fri, 31 Dec 2021 19:49:27 +0000
Message-ID: <152982.c1003442307@nixpkgs.nixlore.dev>
In-Reply-To: <152982@nixpkgs.nixlore.dev>
References: <152982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152982#issuecomment-1003442307
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It either runs if you create that folder, or if you override the socket path with `-s <socket>` (usually needs `-I` if you don't look after your permissions).

I did run it on my m1 Mac. (Although I'm trying to understand how to create a service, so yet only looked at `herd status` after starting the daemon)
