From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [22.11] nodejs-14_x: 14.21.1 -> 14.21.3, node-16_x: 16.18.1 -> 16.19.1, nodejs-18_x: 18.12.1 -> 18.14.1, nodejs-19_x: 19.1.0 -> 19.6.1
Date: Sat, 25 Feb 2023 23:28:04 +0000
Message-ID: <217434.c1445226500@nixpkgs.nixlore.dev>
In-Reply-To: <217434@nixpkgs.nixlore.dev>
References: <217434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217434#issuecomment-1445226500
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for the delay. Thank you for working on this!
I think it's safe to merge it into `release-22.11` directly, since people usually consume 22.11 through Hydra.

I usually merge the Nodejs updates to `master`, because it causes few rebuilds (<1000). And the cases in which I send it to staging(-next) is to avoid merge conflicts or to see whether it causes breakages.

But I'm open to suggestions. In the other thread, Lily mentions a valid point to send it to staging, to avoid contributors to rebuild Node.js before making a PR to `master`. I agree and I think we can adopt it as policy.
