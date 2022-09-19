From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: align to docs, support dynamic flags in `preCheck` script
Date: Mon, 19 Sep 2022 18:47:35 +0000
Message-ID: <191948.c1251411185@nixpkgs.nixlore.dev>
In-Reply-To: <191948@nixpkgs.nixlore.dev>
References: <191948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191948#issuecomment-1251411185
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > so this PR aligns the script behavior to the docs/stdenv instead of just updating the docs to match the current implementation.
> 
> Please do this instead. It looks like I forgot to change the docs after [#185430 (comment)](https://github.com/NixOS/nixpkgs/pull/185430#discussion_r943257522) -- `unittestFlagsArray` is correct (for now, anyways).

Ah ok, will do! I'll open a new PR against master since it won't require a mass-rebuild then. Thanks!
