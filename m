From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Fri, 17 Sep 2021 06:01:40 +0000
Message-ID: <128749.c921522257@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-921522257
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the interest of discussion I went ahead and did an implementation for yarn
https://github.com/NixOS/nixpkgs/pull/138233
(handles both yarn.lock and package-lock.json)
I would be happy to get feedback on it.
My thinking is that if it takes to get another 3 months before we get npmlock2nix in nixpkgs but we can get a fetcher in next week, then it's that much earlier that we can start making a transition for the js eco-system.
