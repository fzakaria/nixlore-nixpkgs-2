From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: repackage using buildNpmPackage
Date: Wed, 03 May 2023 22:19:44 +0000
Message-ID: <229512.c1533827552@nixpkgs.nixlore.dev>
In-Reply-To: <229512@nixpkgs.nixlore.dev>
References: <229512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229512#issuecomment-1533827552
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've had to link the long `$out/lib/node_modules/antora-build/packages/cli/bin/antora` path to `$out/bin/antora` because the the base repository is a monorepo containing a bunch of tools. I tried setting an npm flag `--package cli` to only build the `@antora/cli`, but that doesn't seem to have changed anything. Is there a better way of doing this?

We might need the workspace logic from #218923. I may extract the workspace logic and put it in a newer PR with review comments addressed, so that we can get that in sooner and be able to package more npm monorepos
