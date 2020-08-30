From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navi: 2.9.0 -> 2.10.0
Date: Sun, 30 Aug 2020 20:28:39 +0000
Message-ID: <96694.c683466817@nixpkgs.nixlore.dev>
In-Reply-To: <96694@nixpkgs.nixlore.dev>
References: <96694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96694#issuecomment-683466817
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release adds support for using output of `tldr` as a cheatsheet, but not all `tldr` clients are supported. [Ideally](https://github.com/denisidoro/navi/blob/531a0a750870dce7e1e9b353bd84ba5210202760/src/tldr.rs#L113), users would use [`tealdeer`](https://github.com/dbrgn/tealdeer), but it requires managing cache — I'm not sure if it can be or should be addressed during packaging, or if we should leave it up to users to decide what `tldr` client to use?
