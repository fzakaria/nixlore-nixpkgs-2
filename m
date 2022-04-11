From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: more precise dependency ignorance
Date: Mon, 11 Apr 2022 01:31:40 +0000
Message-ID: <167397.c1094453464@nixpkgs.nixlore.dev>
In-Reply-To: <167397@nixpkgs.nixlore.dev>
References: <167397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167397#issuecomment-1094453464
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, just pushed an updated set of commits that maintain the current behavior (`autoPatchelfIgnoreMissingDeps = true;`) with a deprecation notice. Also added a few commits that demonstrate examples of the new usage. I imagine this may be useful for other packages looking to update their usage of `autoPatchelfIgnoreMissingDeps`. So we're fully backward-compatible now.

I have tested this on packages with `autoPatchelfIgnoreMissingDeps = true;`, packages with `autoPatchelfIgnoreMissingDeps = false;`, packages with `autoPatchelfIgnoreMissingDeps = [ ... custom list ... ];`, and packages that do not specify `autoPatchelfIgnoreMissingDeps` at all.
