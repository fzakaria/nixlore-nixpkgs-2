From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Barrier package failing to build
Date: Sun, 24 Apr 2022 18:13:53 +0000
Message-ID: <170103.c1107891187@nixpkgs.nixlore.dev>
In-Reply-To: <170103@nixpkgs.nixlore.dev>
References: <170103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170103#issuecomment-1107891187
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use `barrier` but took a look out of curiosity. It was an upstream problem that is fixed by [this commit](https://github.com/debauchee/barrier/commit/4b12265ae5d324b942698a3177e1d8b1749414d7) a few commits after the latest 2.4.0 release. There hasn't been a new release since then. Is the best thing to do here pull down that commit as an isolated patch or to bump the revision that's pulled down to that (untagged) revision?
