From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Wed, 06 Oct 2021 09:52:52 +0000
Message-ID: <140701.c935872760@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-935872760
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this sufficient to perform a proper build?
> 
> I would assume you tried, but we'll need to know.

It is sufficient to build an `offline_cache` equivalent to one provided by a yarn2nix `yarn.nix`. I have tested with some big yarn.lock files of applications packaged in nixpkgs, including hedgedoc, which has some git dependencies.
