From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: point fetch-deps at module's deps file by default
Date: Tue, 28 Feb 2023 18:56:29 +0000
Message-ID: <218849.c1448698243@nixpkgs.nixlore.dev>
In-Reply-To: <218849@nixpkgs.nixlore.dev>
References: <218849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218849#issuecomment-1448698243
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on something similar here: https://github.com/corngood/nixpkgs/commit/0a1b9030a1c6acd3d3e970bde173820080e9c145

Some of it may be useful, as it has doc updates, deals with github-runner, removes the args from the various update scripts and adds a script for updating all packages.

The only TODO I had was that there's at least one package that doesn't directly reference a file in `nugetDeps`.  I think you covered that in your implementation.
