From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: pull upstream fix for gcc-12
Date: Fri, 26 Nov 2021 08:43:23 +0000
Message-ID: <147470.r816538675@nixpkgs.nixlore.dev>
In-Reply-To: <147470@nixpkgs.nixlore.dev>
References: <147470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147470#pullrequestreview-816538675
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @trofi ,

Thanks for the PR.  This looks overall good, but considering the number of rebuilds that GDB causes, I think this PR should be targeting `staging`, not `main`.
