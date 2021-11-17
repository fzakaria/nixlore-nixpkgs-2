From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: revert bad update
Date: Wed, 17 Nov 2021 17:17:55 +0000
Message-ID: <146342.c971789641@nixpkgs.nixlore.dev>
In-Reply-To: <146342@nixpkgs.nixlore.dev>
References: <146342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146342#issuecomment-971789641
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, the last commit in [upstream](https://github.com/flazz/vim-colorschemes) was https://github.com/flazz/vim-colorschemes/commit/fd8f122cef604330c96a6a6e434682dbdfb878c9, which is the rev that is left unchanged by the commit, from **15 May 2020**—can't imagine how such a race condition would happen.
