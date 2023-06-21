From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Wed, 21 Jun 2023 14:07:08 +0000
Message-ID: <232963.c1600904897@nixpkgs.nixlore.dev>
In-Reply-To: <232963@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#issuecomment-1600904897
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be backported to stable, yes.

Regarding 1.26, I assume you're talking about [CVE-2023-27561](https://github.com/kubernetes/kubernetes/pull/117691)?

For that, we should also be making sure we get 1.26 updated (from 1.26.4 -> 1.26.6) on master and then also backported to stable.

I'll mark this for backport, and open a PR for the 1.26 update shortly (assuming there's no surprises there).
