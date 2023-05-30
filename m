From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Tue, 30 May 2023 21:58:58 +0000
Message-ID: <229475.c1569162449@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-1569162449
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can also upload the package-lock.json to somewhere with buildNpmPackage.

Perhaps a separate github repo? We could put each lock file into a separate branch/tag, to avoid downloading unrelated locks. Upon request a bot could fetch a package source, `npm install --package-lock-only`, and commit it to a new branch, then reply with download url, `fetchurl` hash for the lock file, and the `prefetch-npm-deps` hash.

EDIT: or gists, they work too
