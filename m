From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage fails to build git dependencies
Date: Wed, 28 Jun 2023 12:33:23 +0000
Message-ID: <240243.c1611319240@nixpkgs.nixlore.dev>
In-Reply-To: <240243@nixpkgs.nixlore.dev>
References: <240243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240243#issuecomment-1611319240
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need `forceGitDeps = true`, then it's an upstream issue and unlikely to work in any reproducible manner (because the dev deps needed to build git dependencies aren't locked anywhere)
