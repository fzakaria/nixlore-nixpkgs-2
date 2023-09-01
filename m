From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.307.1 -> 2.308.0
Date: Fri, 01 Sep 2023 14:16:49 +0000
Message-ID: <249103.c1702820837@nixpkgs.nixlore.dev>
In-Reply-To: <249103@nixpkgs.nixlore.dev>
References: <249103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249103#issuecomment-1702820837
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the usefulness of withNode16 = false (the default) is severely limited at the moment. [Not even checking out a repository will work](https://github.com/actions/checkout/blob/96f53100ba2a5449eb71d2e6604bbcd94b9449b5/action.yml#L87).

If we're introducing what is, practically speaking, a breaking change, why are we making it the default option? Should we not default to `node16`?

And is there anything else holding this up? The GitHub runner release schedule is fairly aggressive, and I'd rather not let us get to a point where unstable is packaging a runner that will not work.
