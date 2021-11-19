From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.15.3 -> 1.16.2
Date: Fri, 19 Nov 2021 13:51:48 +0000
Message-ID: <146543.c974090341@nixpkgs.nixlore.dev>
In-Reply-To: <146543@nixpkgs.nixlore.dev>
References: <146543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146543#issuecomment-974090341
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried enabling tests again, plenty of them fail because they need build output (like mentioned by derivation author) and some of them fail because cache directory creation fails.
> 
> Log: [gist.github.com/mikroskeem/30664296a11091a60b65e71f7429b27a](https://gist.github.com/mikroskeem/30664296a11091a60b65e71f7429b27a)

Thanks for giving the tests a try again.
Yeah I used to maintain a short list of skipped tests but there ended up being more and more breaking each release and it made updating quite a chore
