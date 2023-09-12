From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage fails to build piston
Date: Tue, 12 Sep 2023 21:20:19 +0000
Message-ID: <245849.c1716461177@nixpkgs.nixlore.dev>
In-Reply-To: <245849@nixpkgs.nixlore.dev>
References: <245849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245849#issuecomment-1716461177
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given node-waitpid does not have any actual dependencies, we can actually probably make this work

I'll see about adding detection logic for when there just are no dependencies to prefetch-npm-deps, which should make this work

Edit: Wait... `forceGitDeps` would bypass that check, so something else is wrong then :(
