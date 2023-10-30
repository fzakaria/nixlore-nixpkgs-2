From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium: 4.12.0 -> 4.14.0
Date: Mon, 30 Oct 2023 17:33:59 +0000
Message-ID: <257728.c1785727706@nixpkgs.nixlore.dev>
In-Reply-To: <257728@nixpkgs.nixlore.dev>
References: <257728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257728#issuecomment-1785727706
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current python3Packages.selenium version in master is 4.12.0. But it introduced problems using it, which also affect running [some NixOS tests](https://github.com/NixOS/nixpkgs/pull/260518#issuecomment-1785410436). @mweinelt, as for now, I would kindly suggest to revert python3Packages.selenium package back to the working version 4.8.0 or provide a hotfix. While solving the remaining problems (e.g. selenium-manager related) through this issue.
