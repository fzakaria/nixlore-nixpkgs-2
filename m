From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 not bulding on mac M1 due to failed checks
Date: Wed, 14 Jul 2021 11:46:37 +0000
Message-ID: <130012.c879823472@nixpkgs.nixlore.dev>
In-Reply-To: <130012@nixpkgs.nixlore.dev>
References: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012#issuecomment-879823472
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say yes! Let's just add a comment that references that the issue is fixed
something like
`# remove when https://github.com/erlang/rebar3/commit/11055384dbd5bf7d181bca83a33b0e100275ff21 is released`
(feel free to edit the comment as you see fit. I would like a reference so that we don't forget to remove the patch.
But yes, I think it's valuable until the fixe lands.
