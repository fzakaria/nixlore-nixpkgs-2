From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/pending-set.yml: failed -> pending
Date: Sun, 30 Aug 2020 23:55:46 +0000
Message-ID: <96707.c683488222@nixpkgs.nixlore.dev>
In-Reply-To: <96707@nixpkgs.nixlore.dev>
References: <96707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96707#issuecomment-683488222
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do pending tasks block merge

No, but the reason it is set to failed is:

> https://github.com/NixOS/nixpkgs/pull/96056#discussion_r475936609
> currently ofborg only sends `check_suite` at the end of eval so a PR that fails early will stay as pending
