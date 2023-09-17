From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-tools: don't mount /proc into `proot`
Date: Sun, 17 Sep 2023 17:15:29 +0000
Message-ID: <254517.c1722522850@nixpkgs.nixlore.dev>
In-Reply-To: <254517@nixpkgs.nixlore.dev>
References: <254517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254517#issuecomment-1722522850
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we make our own tooling weaker because of restrictions found in one execution environment.
We could consider adding a flag for compatibility but the default should be the old behavior.
Make sure to document the workaround and if you want it to stick around, please also write a test for it.
