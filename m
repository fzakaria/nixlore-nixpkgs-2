From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate existing usages of fixup_yarn_lock with fixup-yarn-lock from prefetch-yarn-deps
Date: Tue, 16 Jan 2024 23:12:42 +0000
Message-ID: <240174.c1894669671@nixpkgs.nixlore.dev>
In-Reply-To: <240174@nixpkgs.nixlore.dev>
References: <240174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240174#issuecomment-1894669671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be a drop-in replacement, just by adding `prefetch-yarn-deps` to `nativeBuildInputs` and changing the `fixup_yarn_lock` invocation to `fixup-yarn-lock`

I have encountered one issue with that. fixup-yarn-lock has an extra dependency on nix-prefetch-git and through that git-lfs which busted a cache for me because I update my standard golang compiler. Is there a possibility to reduce the dependencies of prefetch-yarn-deps/nix-prefetch-git?
