From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.basement: mark broken on i686-linux
Date: Mon, 22 May 2023 21:57:12 +0000
Message-ID: <233483.c1558075700@nixpkgs.nixlore.dev>
In-Reply-To: <233483@nixpkgs.nixlore.dev>
References: <233483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233483#issuecomment-1558075700
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Hydra even attempt to build this? I think it may not be worth marking it as broken, as no one will notice it unbreaking potentially leaving a stale broken flag.
