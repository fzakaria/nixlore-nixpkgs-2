From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-yarn-deps: add `fixup-yarn-lock` command to fixup a yarn.lock
Date: Tue, 07 Mar 2023 14:56:12 +0000
Message-ID: <214062.c1458315532@nixpkgs.nixlore.dev>
In-Reply-To: <214062@nixpkgs.nixlore.dev>
References: <214062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214062#issuecomment-1458315532
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka, gentle ping if you have some time to comment on the above refactor to see if that was more of what you were wanting

It would be nice to have this because it fixes issues with some `yarn.lock` files, and it is also nice to avoid depending on yarn2nix for derivations that use `fetchYarnDeps` but call a build script with yarn themselves (and also could be useful for #210814)

Thank you again!
