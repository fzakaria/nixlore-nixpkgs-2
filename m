From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2021e -> 2022a
Date: Wed, 23 Mar 2022 09:56:49 +0000
Message-ID: <164567.c1076171207@nixpkgs.nixlore.dev>
In-Reply-To: <164567@nixpkgs.nixlore.dev>
References: <164567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164567#issuecomment-1076171207
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging!

@ajs124, do you think this change should be backported to staging-21.11? It still uses version 2021c, i.e. it is now 3 releases behind. The backport must be manual, since this commit for 2021e will conflict with the 2021c version.
